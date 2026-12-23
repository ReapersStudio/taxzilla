class UpsertVerticalRequest {
  String name;

  UpsertVerticalRequest({required this.name});

  Map<String, dynamic> toJson() => {'name': name};
}
