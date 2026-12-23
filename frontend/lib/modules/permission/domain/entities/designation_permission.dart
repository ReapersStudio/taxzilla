import 'package:json_annotation/json_annotation.dart';

part 'designation_permission.g.dart';

@JsonSerializable()
class DesignationPermission {
  bool? access;
  bool? createDesignation;
  bool? viewDesignations;
  bool? editDesignations;
  bool? deactivateDesignation;
  bool? activateDesignation;

  DesignationPermission({
    this.access,
    this.createDesignation,
    this.viewDesignations,
    this.editDesignations,
    this.deactivateDesignation,
    this.activateDesignation,
  });

  factory DesignationPermission.fromJson(Map<String, dynamic> json) =>
      _$DesignationPermissionFromJson(json);
}
