enum UserRole {
  cro(id: 'cro', name: 'CRO'),
  pro(id: 'pro', name: 'PRO'),
  admin(id: 'admin', name: 'Admin');

  const UserRole({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension UserRoleExtension on List<UserRole> {
  bool get isAdministration =>
      contains(UserRole.admin) && contains(UserRole.cro);

  bool get isCRO => contains(UserRole.cro);
}
