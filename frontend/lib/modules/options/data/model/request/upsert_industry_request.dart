class UpsertIndustryRequest {
  String name;

  UpsertIndustryRequest({
    required this.name,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }

  factory UpsertIndustryRequest.fromJson(Map<String, dynamic> json) {
    return UpsertIndustryRequest(
      name: json['name'] as String,
    );
  }
}
