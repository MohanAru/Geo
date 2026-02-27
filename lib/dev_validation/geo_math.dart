import 'dart:math';

import 'package:geolocationpro/dev_validation/site_config.dart';

double distanceInMeters(double lat1, double lon1, double lat2, double lon2) {
  const earthRadius = 6371000; // meters

  final dLat = _degToRad(lat2 - lat1);
  final dLon = _degToRad(lon2 - lon1);

  final a =
      sin(dLat / 2) * sin(dLat / 2) +
      cos(_degToRad(lat1)) *
          cos(_degToRad(lat2)) *
          sin(dLon / 2) *
          sin(dLon / 2);

  final c = 2 * atan2(sqrt(a), sqrt(1 - a));
  return earthRadius * c;
}

double _degToRad(double deg) => deg * pi / 180;
bool isPointInsidePolygon(double lat, double lng, List<LatLng> polygon) {
  bool inside = false;

  // Treat longitude as X, latitude as Y
  for (int i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final xi = polygon[i].lng;
    final yi = polygon[i].lat;

    final xj = polygon[j].lng;
    final yj = polygon[j].lat;

    final intersect =
        ((yi > lat) != (yj > lat)) &&
        (lng < (xj - xi) * (lat - yi) / (yj - yi) + xi);

    if (intersect) inside = !inside;
  }

  return inside;
}
