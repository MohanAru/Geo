import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart' as ll;

/// Single reusable distance calculator
final distanceCalculatorProvider = Provider<ll.Distance>((ref) {
  return const ll.Distance();
});
