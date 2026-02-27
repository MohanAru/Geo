// import 'package:hive/hive.dart';
// import 'package:geolocationpro/models/location_poinst.dart';

// class OfflineRepository {
//   static const String boxName = 'locations_box';

//   Future<void> init() async {
//     if (!Hive.isBoxOpen(boxName)) {
//       await Hive.openBox<LocationPoint>(boxName);
//     }
//   }

//   Future<void> savePoint(LocationPoint p) async {
//     final box = Hive.box<LocationPoint>(boxName);
//     await box.add(p);
//   }

//   List<LocationPoint> getAllPoints() {
//     final box = Hive.box<LocationPoint>(boxName);
//     return box.values.toList();
//   }

//   Future<void> markSynced(List<int> keys) async {
//     final box = Hive.box<LocationPoint>(boxName);
//     for (final k in keys) {
//       final item = box.getAt(k);
//       if (item != null) {
//         final updated = LocationPoint(
//           latitude: item.latitude,
//           longitude: item.longitude,
//           timestamp: item.timestamp,
//           accuracy: item.accuracy,
//           synced: true,
//         );
//         await box.putAt(k, updated);
//       }
//     }
//   }

//   Future<void> clearAll() async {
//     final box = Hive.box<LocationPoint>(boxName);
//     await box.clear();
//   }
// }
