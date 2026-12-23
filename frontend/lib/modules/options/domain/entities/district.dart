import 'package:json_annotation/json_annotation.dart';

part 'district.g.dart';

@JsonSerializable()
class District {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final String? state;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;

  const District({
    required this.id,
    this.name,
    this.state,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory District.fromJson(Map<String, dynamic> json) =>
      _$DistrictFromJson(json);
}
