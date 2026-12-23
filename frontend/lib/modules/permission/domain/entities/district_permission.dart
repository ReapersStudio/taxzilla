import 'package:json_annotation/json_annotation.dart';

part 'district_permission.g.dart';

@JsonSerializable()
class DistrictPermission {
  bool? access;
  bool? createDistrict;
  bool? viewDistricts;
  bool? editDistrict;
  bool? deactivateDistrict;
  bool? activateDistrict;

  DistrictPermission({
    this.access,
    this.createDistrict,
    this.viewDistricts,
    this.editDistrict,
    this.deactivateDistrict,
    this.activateDistrict,
  });

  factory DistrictPermission.fromJson(Map<String, dynamic> json) =>
      _$DistrictPermissionFromJson(json);
}
