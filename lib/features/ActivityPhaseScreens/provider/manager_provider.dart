import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/manager_model.dart';

final managerProvider =
    StateNotifierProvider<ManagerNotifier, List<ManagerModel>>(
      (ref) => ManagerNotifier(),
    );

class ManagerNotifier extends StateNotifier<List<ManagerModel>> {
  ManagerNotifier()
    : super(
        List.generate(
          5,
          (i) => ManagerModel(
            id: "MGR-${i + 1}",
            name: "Manager ${i + 1}",
            email: "manager${i + 1}@company.com",
            assignedSiteIds: [],
          ),
        ),
      );

  void addManager(String name, String email) {
    state = [
      ...state,
      ManagerModel(
        id: "MGR-${state.length + 1}",
        name: name,
        email: email,
        assignedSiteIds: [],
      ),
    ];
  }

  void deleteManager(String id) {
    state = state.where((m) => m.id != id).toList();
  }

  void toggleSiteAssignment(String managerId, String siteId) {
    state = [
      for (final m in state)
        if (m.id == managerId)
          ManagerModel(
            id: m.id,
            name: m.name,
            email: m.email,
            assignedSiteIds: m.assignedSiteIds.contains(siteId)
                ? (List.of(m.assignedSiteIds)..remove(siteId))
                : [...m.assignedSiteIds, siteId],
          )
        else
          m,
    ];
  }
}
