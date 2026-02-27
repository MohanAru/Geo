// import 'package:geolocator/geolocator.dart';
// import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
// import 'package:geolocationpro/models/location_poinst.dart';

// class LocationService {
//   Future<LocationPoint?> fetchCurrentLocation() async {
//     try {
//       bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//       if (!serviceEnabled) return null;

//       LocationPermission permission = await Geolocator.checkPermission();
//       if (permission == LocationPermission.denied)
//         permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.deniedForever) return null;

//       final pos = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//       return LocationPoint(
//         latitude: pos.latitude,
//         longitude: pos.longitude,
//         timestamp: DateTime.now(),
//       );
//     } catch (_) {
//       return null;
//     }
//   }
// }
