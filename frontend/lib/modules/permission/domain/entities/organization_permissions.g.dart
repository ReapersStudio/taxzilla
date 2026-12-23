// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'organization_permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrganizationPermissions _$OrganizationPermissionsFromJson(
  Map<String, dynamic> json,
) => OrganizationPermissions(
  branch: json['branch'] == null
      ? null
      : BranchPermission.fromJson(json['branch'] as Map<String, dynamic>),
  department: json['department'] == null
      ? null
      : DepartmentPermission.fromJson(
          json['department'] as Map<String, dynamic>,
        ),
  designation: json['designation'] == null
      ? null
      : DesignationPermission.fromJson(
          json['designation'] as Map<String, dynamic>,
        ),
  employee: json['employee'] == null
      ? null
      : EmployeePermission.fromJson(json['employee'] as Map<String, dynamic>),
  config: json['config'] == null
      ? null
      : ConfigsPermission.fromJson(json['config'] as Map<String, dynamic>),
  migration: json['migration'] == null
      ? null
      : MigrationPermission.fromJson(json['migration'] as Map<String, dynamic>),
);
