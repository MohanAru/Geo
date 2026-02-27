import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/core/services/locationService.dart';

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});
