enum UserRole { admin, manager, worker, unknown }

UserRole parseRole(String role) {
  switch (role.toUpperCase()) {
    case "ADMIN":
      return UserRole.admin;

    case "MANAGER":
      return UserRole.manager;

    case "WORKER":
      return UserRole.worker;

    default:
      return UserRole.unknown;
  }
}
