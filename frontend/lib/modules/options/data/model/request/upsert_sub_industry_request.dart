class UpsertSubIndustryRequest {
  String name;
  String industry;

  UpsertSubIndustryRequest({
    required this.name,
    required this.industry,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'industry': industry,
    };
  }

  factory UpsertSubIndustryRequest.fromJson(Map<String, dynamic> json) {
    return UpsertSubIndustryRequest(
      name: json['name'] as String,
      industry: json['industry'] as String,
    );
  }
}
