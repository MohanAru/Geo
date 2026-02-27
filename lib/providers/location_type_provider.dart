import 'package:flutter_riverpod/legacy.dart';

enum LocationType { office, site }

final locationTypeProvider = StateProvider<LocationType?>((ref) => null);
