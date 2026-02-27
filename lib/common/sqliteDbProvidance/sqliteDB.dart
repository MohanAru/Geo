import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocationDatabase {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    final path = join(await getDatabasesPath(), "locations.db");

    _db = await openDatabase(
      path,
      version: 2, // ✅ increase version
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE locations(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          latitude REAL,
          longitude REAL,
          altitude REAL,
          timestamp INTEGER,
          source TEXT,
          synced INTEGER
        )
        ''');
      },

      /// ✅ handle existing users
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            "ALTER TABLE locations ADD COLUMN altitude REAL DEFAULT 0",
          );
          await db.execute(
            "ALTER TABLE locations ADD COLUMN source TEXT DEFAULT ''",
          );
        }
      },
    );

    return _db!;
  }
}
