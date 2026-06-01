enum AppRole { user, technician, manager }

AppRole parseAppRole(String? raw, {AppRole fallback = AppRole.user}) {
  switch (raw?.trim().toLowerCase()) {
    case 'user':
      return AppRole.user;
    case 'technician':
    case 'worker':
      return AppRole.technician;
    case 'manager':
    case 'admin':
      return AppRole.manager;
    default:
      return fallback;
  }
}
