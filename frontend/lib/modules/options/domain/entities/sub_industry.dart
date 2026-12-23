import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';

part 'sub_industry.g.dart';

@JsonSerializable()
class SubIndustry {
  @JsonKey(name: '_id')
  String id;
  String? name;
  Industry? industry;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  SubIndustry({
    required this.id,
    this.name,
    this.industry,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory SubIndustry.fromJson(Map<String, dynamic> json) =>
      _$SubIndustryFromJson(json);
}
