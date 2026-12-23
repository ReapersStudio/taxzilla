class ApplyDesignationPermissionRequest {
  final String designation;

  ApplyDesignationPermissionRequest({required this.designation});

  Map<String, dynamic> toJson() => {'designation': designation};
}
