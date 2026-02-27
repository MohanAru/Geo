class Manager {
  final String id;
  final String name;
  final String department;

  Manager({required this.id, required this.name, required this.department});
}

class Site {
  final String id;
  final String name;

  /// PRD-driven flags
  final bool assignedToSelectedManager;
  final bool assignedToOtherManager;

  Site({
    required this.id,
    required this.name,
    required this.assignedToSelectedManager,
    required this.assignedToOtherManager,
  });

  /// If assigned elsewhere, admin cannot modify
  bool get isLocked => assignedToOtherManager;
}
