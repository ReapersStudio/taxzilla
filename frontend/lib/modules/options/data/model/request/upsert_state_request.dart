class UpsertStateRequest {
  String name;
  String country;

  UpsertStateRequest({
    required this.name,
    required this.country,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'country': country,
    };
  }

  factory UpsertStateRequest.fromJson(Map<String, dynamic> json) {
    return UpsertStateRequest(
      name: json['name'] as String,
      country: json['country'] as String,
    );
  }
}
