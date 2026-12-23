class UpsertVendorTypeRequest {
  String name;

  UpsertVendorTypeRequest({required this.name});

  Map<String, dynamic> toJson() => {'name': name};
}
