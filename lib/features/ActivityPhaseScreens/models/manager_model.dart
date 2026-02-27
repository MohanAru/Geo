class ManagerModel {
  final String id;
  String name;
  String email;
  List<String> assignedSiteIds;

  ManagerModel({
    required this.id,
    required this.name,
    required this.email,
    required this.assignedSiteIds,
  });
}

