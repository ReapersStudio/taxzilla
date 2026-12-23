class UpsertDistrictRequest {
  String name;
  String state;

  UpsertDistrictRequest({
    required this.name,
    required this.state,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'state': state,
    };
  }

  factory UpsertDistrictRequest.fromJson(Map<String, dynamic> json) {
    return UpsertDistrictRequest(
      name: json['name'] as String,
      state: json['state'] as String,
    );
  }
}
