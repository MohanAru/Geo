import 'package:flutter_riverpod/legacy.dart';

final homeProvider = StateProvider.autoDispose<int>((ref) {
  return 0;
});
