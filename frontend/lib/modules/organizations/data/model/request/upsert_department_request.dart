class UpsertDepartmentRequest {
  String name;
  String description;
  String code;

  UpsertDepartmentRequest({
    required this.name,
    required this.description,
    required this.code,
  });

  Map<String, dynamic> toJson() =>
      {'name': name, 'description': description, 'code': code};
}
