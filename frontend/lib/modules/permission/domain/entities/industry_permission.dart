import 'package:json_annotation/json_annotation.dart';

part 'industry_permission.g.dart';

@JsonSerializable()
class IndustryPermission {
  bool? access;
  bool? createIndustry;
  bool? viewIndustries;
  bool? editIndustry;
  bool? deactivateIndustry;
  bool? activateIndustry;

  IndustryPermission({
    this.access,
    this.createIndustry,
    this.viewIndustries,
    this.editIndustry,
    this.deactivateIndustry,
    this.activateIndustry,
  });

  factory IndustryPermission.fromJson(Map<String, dynamic> json) =>
      _$IndustryPermissionFromJson(json);
}
