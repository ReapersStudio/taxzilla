class UpdatePermissionRequest {
  final bool isEnabled;
  final String permission;

  UpdatePermissionRequest({
    required this.isEnabled,
    required this.permission,
  });

  Map<String, dynamic> toJson() =>
      {'isEnabled': isEnabled, 'permission': permission};
}
