import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_background_geolocation/flutter_background_geolocation.dart'
    as bg;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/RepositoryLayer/sqliteDBRepo.dart';
import 'package:geolocationpro/models/location_poinst.dart';
import 'package:geolocationpro/providers/home_screen/punch_status_notifier.dart';
import 'package:geolocationpro/providers/locationProvider.dart';
import 'package:geolocationpro/providers/userLocationProviderFetch/tracking_config_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:latlong2/latlong.dart' as ll;

/// ----------------------
/// 🔥 BACKGROUND TRACKING
/// ----------------------
bool _listenersAttached = false;

/// ----------------------
/// 🚀 CHECK-IN STATE
/// ----------------------
///
enum CheckInUiEvent {
  checkInSuccess,
  checkOutSuccess,
  permissionDenied,
  checkInFailed,
  requestCheckoutConfirmation,
}

final checkInUiEventProvider = StateProvider<CheckInUiEvent?>((ref) => null);
final checkInStateProvider =
    StateNotifierProvider<CheckInStateNotifier, AsyncValue<bool>>(
      (ref) => CheckInStateNotifier(ref),
    );

class CheckInStateNotifier extends StateNotifier<AsyncValue<bool>> {
  final Ref ref;

  CheckInStateNotifier(this.ref) : super(const AsyncValue.loading()) {
    _restoreState();
  }

  /* ---------------- HELPERS ---------------- */

  void _setCheckedIn(bool value) {
    state = AsyncValue.data(value);
  }

  void _emit(CheckInUiEvent event) {
    ref.read(checkInUiEventProvider.notifier).state = event;
  }

  Future<bool> _isCheckedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isCheckedIn") ?? false;
  }

  Future<void> _ensureBgRunning() async {
    final bgState = await bg.BackgroundGeolocation.state;
    print(
      "🚀 Ensuring background tracking is running | enabled=${bgState.enabled}",
    );
    if (!bgState.enabled) {
      await initializeBackgroundTracking(
        ref: ref,
        onCheckInStateChanged: _setCheckedIn,
      );
      await ref.read(locationListProvider.notifier).refreshFromPrefs();
    }
  }

  /// 🔐 Validate geofence really running
  Future<bool> _isBgReallyRunning() async {
    final bgState = await bg.BackgroundGeolocation.state;
    return bgState.enabled;
  }

  /* ---------------- RESTORE ---------------- */

  Future<void> _restoreState() async {
    final checkedIn = await _isCheckedIn();

    if (!checkedIn) {
      _setCheckedIn(false);
      ref.read(punchStatusProvider.notifier).punchOut();
      return;
    }

    await _ensureBgRunning();

    final isRunning = await _isBgReallyRunning();

    if (isRunning) {
      // ✅ Resume timer only if tracking alive
      ref.read(punchStatusProvider.notifier).punchIn();
      _setCheckedIn(true);
    } else {
      // ❌ Tracking failed → reset safely
      ref.read(punchStatusProvider.notifier).punchOut();
      _setCheckedIn(false);
    }
  }

  /* ---------------- HEALTH CHECK ---------------- */

  Future<void> ensureTrackingHealthy() async {
    state = const AsyncValue.loading();

    final checkedIn = await _isCheckedIn();

    if (!checkedIn) {
      _setCheckedIn(false);
      ref.read(punchStatusProvider.notifier).punchOut();
      return;
    }

    await _ensureBgRunning();

    final isRunning = await _isBgReallyRunning();

    if (isRunning) {
      ref.read(punchStatusProvider.notifier).punchIn();
      _setCheckedIn(true);
    } else {
      ref.read(punchStatusProvider.notifier).punchOut();
      _setCheckedIn(false);
    }
  }

  /* ---------------- PUBLIC API ---------------- */

  Future<void> setCheckIn(bool value) async {
    if (value) {
      await _checkIn();
    } else {
      // 🔑 IMPORTANT: restore current state
      final isCheckedIn = await _isCheckedIn();
      _setCheckedIn(isCheckedIn);

      _emit(CheckInUiEvent.requestCheckoutConfirmation);
    }
  }

  /* ---------------- CHECK-IN ---------------- */

  Future<void> _checkIn() async {
    state = const AsyncValue.loading();

    try {
      // Permission & GPS
      final hasPermission = await ensureLocationPermission();
      final gpsEnabled = await ensureLocationServiceEnabled();

      if (!hasPermission || !gpsEnabled) {
        _emit(CheckInUiEvent.permissionDenied);
        _setCheckedIn(false);
        return;
      }
      bg.Location location;
      // Warm-up GPS
      location = await bg.BackgroundGeolocation.getCurrentPosition(
        desiredAccuracy: 10,
        maximumAge: 5000,
        timeout: 30,
        persist: false,
      );

      // ✅ Use safe altitude
      // final altitude = getSafeAltitude(location);

      print(
        "📍 CHECK-IN → "
        "${location.coords.latitude}, ${location.coords.longitude} | "
        // "altitude: $altitude m | "
        "altitude: ${location.coords.altitude} m",
      );

      final point = LocationPoint(
        latitude: location.coords.latitude,
        longitude: location.coords.longitude,
        altitude: location.coords.altitude ?? 0.0,
        timestamp: DateTime.now(),
        source: "checkin",
      );

      await ref.read(locationListProvider.notifier).addUnique(point);

      // Start background tracking
      await _ensureBgRunning();

      // 🔍 Verify plugin really started
      final isRunning = await _isBgReallyRunning();
      if (!isRunning) {
        throw Exception("Background tracking failed to start");
      }

      // Persist state
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isCheckedIn", true);
      await prefs.setString("checkInStatus", "APPROVED");

      // ✅ Start punch timer ONLY NOW
      ref.read(punchStatusProvider.notifier).punchIn();

      // Update UI
      _setCheckedIn(true);
      _emit(CheckInUiEvent.checkInSuccess);
    } catch (e) {
      debugPrint("❌ Check-in failed: $e");

      ref.read(punchStatusProvider.notifier).punchOut();
      _setCheckedIn(false);
      _emit(CheckInUiEvent.checkInFailed);
    }
  }

  /* ---------------- CHECK-OUT ---------------- */

  Future<void> confirmCheckout() async {
    await _checkOut();
  }

  Future<void> _checkOut() async {
    state = const AsyncValue.loading();

    try {
      final bgState = await bg.BackgroundGeolocation.state;

      if (bgState.enabled) {
        await bg.BackgroundGeolocation.changePace(false);
        await bg.BackgroundGeolocation.stop();
      }

      bg.BackgroundGeolocation.removeListeners();
      _listenersAttached = false;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isCheckedIn", false);
      await prefs.remove("checkInStatus");

      // ✅ Stop punch timer ONLY NOW
      ref.read(punchStatusProvider.notifier).punchOut();

      // Final UI
      _setCheckedIn(false);
      _emit(CheckInUiEvent.checkOutSuccess);
    } catch (e) {
      debugPrint("❌ Checkout failed: $e");

      // ⚠️ Keep user checked-in if failure
      _setCheckedIn(true);
      _emit(CheckInUiEvent.checkInFailed);
    }
  }

  /* ---------------- PERMISSIONS ---------------- */

  Future<bool> ensureLocationServiceEnabled() async {
    final providerState = await bg.BackgroundGeolocation.providerState;
    return providerState.enabled;
  }

  Future<bool> ensureLocationPermission() async {
    final status = await bg.BackgroundGeolocation.requestPermission();
    return status == bg.ProviderChangeEvent.AUTHORIZATION_STATUS_ALWAYS ||
        status == bg.ProviderChangeEvent.AUTHORIZATION_STATUS_WHEN_IN_USE;
  }
}

/// Unified helper to process location
/// ----------------------
/// Unified save method
/// ----------------------
Future<void> _handleLocation(
  bg.Location location, {
  required String source,
  Ref? ref,
}) async {
  try {
    final repo = LocationRepository();

    final point = LocationPoint(
      latitude: location.coords.latitude,
      longitude: location.coords.longitude,
      altitude: location.coords.altitude ?? 0,
      timestamp: DateTime.parse(location.timestamp),
      source: source,
    );

    await _saveWithDistanceCheck(point, repo);

    if (ref != null) {
      ref.read(locationListProvider.notifier).refreshFromPrefs();
    }
  } catch (e) {
    debugPrint("Handle location error: $e");
  }
}

Future<void> _saveWithDistanceCheck(
  LocationPoint point,
  LocationRepository repo,
) async {
  final last = await repo.getLast();

  if (last == null) {
    await repo.insert(point);
    return;
  }

  final dist = ll.Distance().distance(
    ll.LatLng(last.latitude, last.longitude),
    ll.LatLng(point.latitude, point.longitude),
  );

  final diff = point.timestamp.difference(last.timestamp).inSeconds;

  /// Moving → save immediately
  if (dist > 10) {
    await repo.insert(point);
    return;
  }

  /// Static → save every 1/2 minutes
  if (diff > 30) {
    await repo.insert(point);
    return;
  }

  print("⏳ Skip duplicate foreground");
}

/// Attach listeners (always call before starting plugin)
Future<void> attachTrackingListeners({
  required void Function(bool checkedIn) onCheckInStateChanged,
  Ref? ref,
}) async {
  if (_listenersAttached) return;
  _listenersAttached = true;
  print("🚀 Attaching background tracking listeners");

  /// ---------------- LOCATION ----------------
  bg.BackgroundGeolocation.onLocation((location) async {
    try {
      print(
        "📍 onLocation → "
        "${location.coords.latitude}, ${location.coords.longitude} | "
        "altitude: ${location.coords.altitude} m | "
        "isMoving: ${location.isMoving}",
      );

      /// Always save — filter duplicates later
      await _handleLocation(
        location,
        source: location.isMoving ? "moving" : "static",
        ref: ref,
      );
    } catch (e) {
      debugPrint("onLocation error: $e");
    }
  });

  /// ---------------- MOTION ----------------
  bg.BackgroundGeolocation.onMotionChange((location) async {
    print(
      "⚡ onMotionChange → "
      "${location.coords.latitude}, ${location.coords.longitude} | "
      "altitude: ${location.coords.altitude} m | "
      "isMoving: ${location.isMoving} | "
      "source: motion",
    );
    try {
      final source = location.isMoving ? "moving" : "stopped";
      await _handleLocation(location, source: source, ref: ref);
    } catch (e) {
      debugPrint("onMotionChange error: $e");
    }
  });

  /// ---------------- HEARTBEAT ----------------
  bg.BackgroundGeolocation.onHeartbeat((_) async {
    try {
      await syncLocationsToServer();
    } catch (e) {
      debugPrint("Heartbeat sync error: $e");
    }
  });

  /// ---------------- PROVIDER CHANGE ----------------
  bg.BackgroundGeolocation.onProviderChange((event) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      /// GPS OFF
      if (!event.enabled) {
        await bg.BackgroundGeolocation.stop();

        await prefs.setBool("gpsOff", true);
        await prefs.setBool("isCheckedIn", false);

        onCheckInStateChanged(false);
        return;
      }

      /// GPS ON
      if (event.enabled) {
        await prefs.setBool("gpsOff", false);

        final checked = prefs.getBool("isCheckedIn") ?? false;

        if (checked) {
          await bg.BackgroundGeolocation.start();
          onCheckInStateChanged(true);
        }
      }
    } catch (e) {
      debugPrint("ProviderChange error: $e");
    }
  });

  /// ---------------- GEOFENCE ----------------
  bg.BackgroundGeolocation.onGeofence((event) {
    debugPrint("⚠️ Geofence → ${event.identifier} ${event.action}");
  });
}

Future<void> initializeBackgroundTracking({
  required Ref ref,
  required void Function(bool) onCheckInStateChanged,
}) async {
  print("🚀 Initializing background tracking");
  await attachTrackingListeners(
    onCheckInStateChanged: onCheckInStateChanged,
    ref: ref,
  );

  final config = ref.read(trackingConfigProvider);

  final state = await bg.BackgroundGeolocation.ready(config);

  if (!state.enabled) {
    await bg.BackgroundGeolocation.start();
  }

  debugPrint("🚀 Background tracking READY | enabled=${state.enabled}");
}
