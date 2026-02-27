// // lib/models/location_point_adapter.dart
// import 'package:hive/hive.dart';
// import 'package:geolocationpro/models/location_poinst.dart';

// class LocationPointAdapter extends TypeAdapter<LocationPoint> {
//   @override
//   final int typeId = 1;

//   @override
//   LocationPoint read(BinaryReader reader) {
//     // must read in same order as written
//     final latitude = reader.readDouble();
//     final longitude = reader.readDouble();
//     final timestampMillis = reader.readInt();
//     final timestamp = DateTime.fromMillisecondsSinceEpoch(timestampMillis);
//     final hasAccuracy = reader.readBool();
//     final accuracy = hasAccuracy ? reader.readDouble() : null;
//     final synced = reader.readBool();
//     return LocationPoint(
//       latitude: latitude,
//       longitude: longitude,
//       timestamp: timestamp,
//       accuracy: accuracy,
//       synced: synced,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, LocationPoint obj) {
//     writer.writeDouble(obj.latitude);
//     writer.writeDouble(obj.longitude);
//     writer.writeInt(obj.timestamp.millisecondsSinceEpoch);
//     if (obj.accuracy != null) {
//       writer.writeBool(true);
//       writer.writeDouble(obj.accuracy!);
//     } else {
//       writer.writeBool(false);
//     }
//     writer.writeBool(obj.synced);
//   }
// }
