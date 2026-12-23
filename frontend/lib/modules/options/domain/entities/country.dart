import 'package:json_annotation/json_annotation.dart';

part 'country.g.dart';

@JsonSerializable()
class Country {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final String? shortName;
  final int? code;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;

  const Country({
    required this.id,
    this.name,
    this.shortName,
    this.code,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  // Map<String, dynamic> toJson() => _$CountryToJson(this);
}
