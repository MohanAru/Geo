class UserProfileModel {
  final String name;
  final String employeeCode;
  final String role;
  final String mobile;
  final String email;
  final String status;

  final String organizationName;

  final String defaultSite;
  final List<String> assignedSites;

  final String managerName;
  final String managerMobile;
  final String managerEmail;

  UserProfileModel({
    required this.name,
    required this.employeeCode,
    required this.role,
    required this.mobile,
    required this.email,
    required this.status,
    required this.organizationName,
    required this.defaultSite,
    required this.assignedSites,
    required this.managerName,
    required this.managerMobile,
    required this.managerEmail,
  });
}
