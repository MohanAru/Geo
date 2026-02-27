import 'package:sqflite/sqflite.dart';
import 'package:geolocationpro/common/sqliteDbProvidance/sqliteDB.dart';
import 'package:geolocationpro/models/location_poinst.dart';

class LocationRepository {
  Future<Database> get _db async => LocationDatabase.database;

  /// ---------------------------------------------------
  /// INSERT LOCATION (avoid duplicates)
  /// ---------------------------------------------------
  Future<void> insert(LocationPoint point) async {
    final db = await _db;

    final last = await db.query("locations", orderBy: "id DESC", limit: 1);

    // Skip duplicate same lat/lng within few seconds
    if (last.isNotEmpty) {
      final lastPoint = LocationPoint.fromMap(last.first);

      final sameLocation =
          lastPoint.latitude == point.latitude &&
          lastPoint.longitude == point.longitude;

      final timeDiff = point.timestamp
          .difference(lastPoint.timestamp)
          .inSeconds;

      if (sameLocation && timeDiff < 10) {
        print("⏭️ Duplicate point skipped");
        return;
      }
    }

    await db.insert(
      "locations",
      point.toMap(),
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  /// ---------------------------------------------------
  /// GET ALL LOCATIONS
  /// ---------------------------------------------------
  Future<List<LocationPoint>> getAll() async {
    final db = await _db;

    final data = await db.query("locations", orderBy: "timestamp ASC");

    return data.map(LocationPoint.fromMap).toList();
  }

  /// ---------------------------------------------------
  /// GET LAST LOCATION (FAST QUERY)
  /// ---------------------------------------------------
  Future<LocationPoint?> getLast() async {
    final db = await _db;

    final data = await db.query("locations", orderBy: "id DESC", limit: 1);

    if (data.isEmpty) return null;

    return LocationPoint.fromMap(data.first);
  }

  /// ---------------------------------------------------
  /// GET UNSYNCED
  /// ---------------------------------------------------
  Future<List<LocationPoint>> getUnsynced() async {
    final db = await _db;

    final data = await db.query(
      "locations",
      where: "synced = ?",
      whereArgs: [0],
      orderBy: "timestamp ASC",
      limit: 500, // prevent huge sync
    );

    return data.map(LocationPoint.fromMap).toList();
  }

  /// ---------------------------------------------------
  /// MARK SYNCED
  /// ---------------------------------------------------
  Future<void> markSynced(List<LocationPoint> points) async {
    if (points.isEmpty) return;

    final db = await _db;

    final batch = db.batch();

    for (final p in points) {
      batch.update(
        "locations",
        {"synced": 1},
        where: "timestamp = ?",
        whereArgs: [p.timestamp.millisecondsSinceEpoch],
      );
    }

    await batch.commit(noResult: true);
  }

  /// ---------------------------------------------------
  /// DELETE OLD DATA (keep 7 days)
  /// ---------------------------------------------------
  Future<void> deleteOldLocations() async {
    final db = await _db;

    final cutoff = DateTime.now()
        .subtract(const Duration(days: 7))
        .millisecondsSinceEpoch;

    await db.delete("locations", where: "timestamp < ?", whereArgs: [cutoff]);
  }

  /// ---------------------------------------------------
  /// DELETE ALL
  /// ---------------------------------------------------
  Future<void> deleteAll() async {
    final db = await _db;
    await db.delete("locations");
  }
}
