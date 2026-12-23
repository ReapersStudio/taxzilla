import 'package:json_annotation/json_annotation.dart';

part 'employee_permission.g.dart';

@JsonSerializable()
class EmployeePermission {
  bool? access;
  bool? createEmployee;
  bool? viewEmployees;
  bool? editEmployee;
  bool? deactivateEmployee;
  bool? activateEmployee;
  bool? editEmployeePermissions;
  bool? viewEmployeePermissions;

  EmployeePermission({
    this.access,
    this.createEmployee,
    this.viewEmployees,
    this.editEmployee,
    this.deactivateEmployee,
    this.activateEmployee,
    this.editEmployeePermissions,
    this.viewEmployeePermissions,
  });

  factory EmployeePermission.fromJson(Map<String, dynamic> json) =>
      _$EmployeePermissionFromJson(json);
}
