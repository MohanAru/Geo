class Worker {
  final String id;
  final String name;
  final String role;
  final String? assignedManagerId;

  Worker({
    required this.id,
    required this.name,
    required this.role,
    this.assignedManagerId,
    required status,
  });
}

class Manager {
  final String id;
  final String name;
  final String department;

  Manager({required this.id, required this.name, required this.department});
}
