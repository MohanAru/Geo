import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:uuid/uuid.dart';

final savedLocationsProvider =
    StateNotifierProvider<SavedLocationsNotifier, List<SavedLocation>>(
      (ref) => SavedLocationsNotifier(),
    );

class SavedLocationsNotifier extends StateNotifier<List<SavedLocation>> {
  SavedLocationsNotifier() : super([]);

  final _uuid = const Uuid();

  void add({
    required Map<String, dynamic> payload,
    required String previewImage,
  }) {
    final type = payload["type"] as String;

    final count = state.where((e) => e.type == type).length + 1;

    final id = "$type $count";

    final location = SavedLocation(
      id: id,
      type: type,
      payload: payload,
      previewImage: previewImage,
    );

    state = [...state, location];
  }

  void delete(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

class SavedLocation {
  final String id;
  final String type;
  final Map<String, dynamic> payload;
  final String previewImage;

  const SavedLocation({
    required this.id,
    required this.type,
    required this.payload,
    required this.previewImage,
  });
}
