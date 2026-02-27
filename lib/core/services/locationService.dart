import 'package:geocoding/geocoding.dart';

class LocationService {
  Future<LocationMeta> resolveAddress(double lat, double lng) async {
    final placemarks = await placemarkFromCoordinates(lat, lng);

    if (placemarks.isEmpty) {
      return const LocationMeta.unknown();
    }

    final p = placemarks.first;

    return LocationMeta(
      placeName: p.locality ?? '',
      address:
          '${p.street}, ${p.subLocality}, ${p.locality}, ${p.administrativeArea}',
      landmark: p.name ?? '',
    );
  }
}

class LocationMeta {
  final String placeName;
  final String address;
  final String landmark;

  const LocationMeta({
    required this.placeName,
    required this.address,
    required this.landmark,
  });

  const LocationMeta.unknown()
    : placeName = 'Unknown',
      address = 'Unable to resolve address',
      landmark = '-';
}
