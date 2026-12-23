class UpsertCountryRequest {
  String name;
  String shortName;
  int code;

  UpsertCountryRequest({
    required this.name,
    required this.shortName,
    required this.code,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'shortName': shortName,
      'code': code,
    };
  }

  factory UpsertCountryRequest.fromJson(Map<String, dynamic> json) {
    return UpsertCountryRequest(
      name: json['name'] as String,
      shortName: json['shortName'] as String,
      code: json['code'] as int,
    );
  }
}
