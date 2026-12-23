class UpsertDesignationRequest {
  String name;

  UpsertDesignationRequest({
    required this.name,
  });

  Map<String, dynamic> toJson() => {'name': name};
}
