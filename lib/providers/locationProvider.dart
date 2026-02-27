// ignore_for_file: invalid_use_of_visible_for_testing_member

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/models/location_poinst.dart';
import 'package:geolocationpro/RepositoryLayer/sqliteDBRepo.dart';

/// ----------------------
/// 📌 SYNC FUNCTION (same name)
/// ----------------------
Future<void> syncLocationsToServer() async {
  // final repo = ref.read(locationRepoProvider);

  // final unsynced = await repo.getUnsynced();

  // if (unsynced.isEmpty) {
  //   print("✅ No locations to sync");
  //   return;
  // }

  // print("📤 Syncing ${unsynced.length} points to admin");

  final repo = LocationRepository();
  final unsynced = await repo.getUnsynced();

  if (unsynced.isEmpty) return;

  try {
    await Future.delayed(const Duration(milliseconds: 500));
    await repo.markSynced(unsynced);
    print("✅ Heartbeat sync done");
  } catch (e) {
    print("❌ Sync failed $e");
  }
}

/// ----------------------
/// 📌 PROVIDERS
/// ----------------------
final locationRepoProvider = Provider((ref) => LocationRepository());

final locationListProvider =
    StateNotifierProvider<LocationListNotifier, List<LocationPoint>>(
      (ref) => LocationListNotifier(ref),
    );

class LocationListNotifier extends StateNotifier<List<LocationPoint>> {
  final Ref ref;

  LocationListNotifier(this.ref) : super([]) {
    loadFromPrefs(); // name SAME
  }

  /// SAME NAME → now loads from SQLite
  Future<void> loadFromPrefs() async {
    final repo = ref.read(locationRepoProvider);
    final list = await repo.getAll();

    state = list;
    print("Loaded ${list.map((e) => e.toJson())} points from SQLite");
    print("📥 Loaded ${list.length} points from SQLite");
  }

  /// SAME NAME
  Future<void> refreshFromPrefs() async => loadFromPrefs();

  /// SAME NAME
  Future<void> addUnique(LocationPoint point) async {
    final repo = ref.read(locationRepoProvider);
    await repo.insert(point);

    state = [...state, point];
    await refreshFromPrefs(); // ensure state is in sync with DB
    print("📍 Saved → ${point.latitude}, ${point.longitude}");
  }

  /// SAME NAME
  Future<void> deleteAllLocations() async {
    final repo = ref.read(locationRepoProvider);
    await repo.deleteAll();

    state = [];

    print("🗑️ All location points deleted");
  }
}
