import 'package:json_annotation/json_annotation.dart';

part 'sub_industry_permission.g.dart';

@JsonSerializable()
class SubIndustryPermission {
  bool? access;
  bool? createSubIndustry;
  bool? viewSubIndustries;
  bool? editSubIndustry;
  bool? deactivateSubIndustry;
  bool? activateSubIndustry;

  SubIndustryPermission({
    this.access,
    this.createSubIndustry,
    this.viewSubIndustries,
    this.editSubIndustry,
    this.deactivateSubIndustry,
    this.activateSubIndustry,
  });

  factory SubIndustryPermission.fromJson(Map<String, dynamic> json) =>
      _$SubIndustryPermissionFromJson(json);
}
