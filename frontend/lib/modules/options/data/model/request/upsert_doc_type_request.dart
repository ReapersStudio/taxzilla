class UpsertDocTypeRequest {
  String name;

  UpsertDocTypeRequest({required this.name});

  Map<String, dynamic> toJson() => {'name': name};
}
