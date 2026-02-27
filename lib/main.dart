import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocationpro/RepositoryLayer/sqliteDBRepo.dart';
import 'package:geolocationpro/common/sqliteDbProvidance/sqliteDB.dart';

import 'package:flutter_background_geolocation/flutter_background_geolocation.dart'
    as bg;

import 'routes/app_router.dart';
import 'models/location_poinst.dart';
import 'package:latlong2/latlong.dart' as ll;

final AppRouter appRouter = AppRouter();

/// ------------------------------------------------------------
/// HEADLESS BACKGROUND TASK (for terminated app)
/// ------------------------------------------------------------
@pragma('vm:entry-point')
void backgroundGeolocationHeadlessTask(bg.HeadlessEvent event) async {
  WidgetsFlutterBinding.ensureInitialized();

  print("📬 [HEADLESS] Event → ${event.name}");

  try {
    switch (event.name) {
      /// ---------------------------------------------------------
      /// DEVICE BOOT
      /// ---------------------------------------------------------
      case bg.Event.BOOT:
        final state = await bg.BackgroundGeolocation.state;
        print("📟 BOOT → didDeviceReboot: ${state.didDeviceReboot}");
        break;

      /// ---------------------------------------------------------
      /// APP TERMINATED
      /// ---------------------------------------------------------
      case bg.Event.TERMINATE:
        try {
          final loc = await bg.BackgroundGeolocation.getCurrentPosition(
            samples: 1,
            desiredAccuracy: bg.Config.DESIRED_ACCURACY_HIGH,
            persist: true,
          );

          await _saveHeadlessPoint(
            lat: loc.coords.latitude,
            lng: loc.coords.longitude,
            altitude: loc.coords.altitude ?? 0,
            source: "Headless-terminate",
            pluginTimestamp: loc.timestamp, // ⭐ ISO STRING
          );
        } catch (e) {
          print("❌ TERMINATE ERROR → $e");
        }
        break;

      /// ---------------------------------------------------------
      /// LOCATION & MOTION CHANGE
      /// ---------------------------------------------------------
      case bg.Event.LOCATION:
      case bg.Event.MOTIONCHANGE:
        final bg.Location loc = event.event;

        await _saveHeadlessPoint(
          lat: loc.coords.latitude,
          lng: loc.coords.longitude,
          altitude: loc.coords.altitude ?? 0,
          source: loc.isMoving ? "Headless-moving" : "Headless-static",
          pluginTimestamp: loc.timestamp,
        );
        break;

      /// ---------------------------------------------------------
      /// HEARTBEAT
      /// ---------------------------------------------------------
      case bg.Event.HEARTBEAT:
        try {
          final loc = await bg.BackgroundGeolocation.getCurrentPosition(
            persist: false,
          );

          await _saveHeadlessPoint(
            lat: loc.coords.latitude,
            lng: loc.coords.longitude,
            altitude: loc.coords.altitude ?? 0,
            source: "Headless-heartbeat",
            pluginTimestamp: loc.timestamp,
          );
        } catch (e) {
          print("❌ HEARTBEAT ERROR → $e");
        }
        break;

      /// ---------------------------------------------------------
      /// OPTIONAL EVENTS
      /// ---------------------------------------------------------
      case bg.Event.ACTIVITYCHANGE:
        print("🚶 ACTIVITYCHANGE");
        break;

      case bg.Event.GEOFENCE:
        print("📍 GEOFENCE");
        break;

      case bg.Event.CONNECTIVITYCHANGE:
        print("🌐 CONNECTIVITY CHANGE");
        break;

      case bg.Event.POWERSAVECHANGE:
        print("🔋 POWERSAVE");
        break;
    }
  } catch (e, s) {
    print("❌ HEADLESS ERROR → $e");
    print(s);
  }
}

/// ------------------------------------------------------------
/// Save background location with 30-second throttle
/// ------------------------------------------------------------
Future<void> _saveHeadlessPoint({
  required double lat,
  required double lng,
  required double altitude,
  required String source,
  String? pluginTimestamp, // ⭐ FIXED TYPE
}) async {
  try {
    WidgetsFlutterBinding.ensureInitialized();

    final db = await LocationDatabase.database;
    print("📂 DB opened → ${db.path}");

    final repo = LocationRepository();

    /// Convert ISO string → DateTime
    final now = pluginTimestamp != null
        ? DateTime.parse(pluginTimestamp)
        : DateTime.now();

    final last = await repo.getLast();

    if (last != null) {
      final diff = now.difference(last.timestamp).inSeconds;
      final dist = ll.Distance().distance(
        ll.LatLng(last.latitude, last.longitude),
        ll.LatLng(lat, lng),
      );

      /// Moving → save
      if (dist > 10) {
        await repo.insert(
          LocationPoint(
            latitude: lat,
            longitude: lng,
            altitude: altitude,
            timestamp: now,
            source: source,
          ),
        );
        return;
      }

      /// Static → save every 1/2 minutes
      if (diff < 30) {
        print(
          "⏳ Skip duplicate headless in 30s → dist: ${dist.toStringAsFixed(1)}m, time: ${diff}s",
        );
        return;
      }
    }

    await repo.insert(
      LocationPoint(
        latitude: lat,
        longitude: lng,
        altitude: altitude,
        timestamp: now,
        source: source,
      ),
    );

    print("📌 Headless saved → $lat,$lng");
  } catch (e, s) {
    print("❌ SQLite headless error → $e");
    print(s);
  }
}

/// ------------------------------------------------------------
/// MAIN
/// ------------------------------------------------------------
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// REGISTER HEADLESS TRACKER
  bg.BackgroundGeolocation.registerHeadlessTask(
    backgroundGeolocationHeadlessTask,
  );

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      /// ✅ Base design size (industry standard)
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          routerConfig: appRouter.config(),
          title: "GeoFence",
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
        );
      },
    );
  }
}
