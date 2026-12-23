import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/branch_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/configs_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/department_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/designation_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/employee_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/migration_permission.dart';

part 'organization_permissions.g.dart';

@JsonSerializable()
class OrganizationPermissions {
  BranchPermission? branch;
  DepartmentPermission? department;
  DesignationPermission? designation;
  EmployeePermission? employee;
  ConfigsPermission? config;
  MigrationPermission? migration;

  OrganizationPermissions({
    this.branch,
    this.department,
    this.designation,
    this.employee,
    this.config,
    this.migration,
  });

  factory OrganizationPermissions.fromJson(Map<String, dynamic> json) =>
      _$OrganizationPermissionsFromJson(json);
}
