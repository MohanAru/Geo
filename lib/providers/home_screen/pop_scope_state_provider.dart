import 'package:flutter_riverpod/legacy.dart';

final popScopeStateProvider = StateProvider.autoDispose<int>((ref) {
  return 0;
});
