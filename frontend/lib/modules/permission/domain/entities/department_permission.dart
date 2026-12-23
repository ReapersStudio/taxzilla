import 'package:json_annotation/json_annotation.dart';

part 'department_permission.g.dart';

@JsonSerializable()
class DepartmentPermission {
  bool? access;
  bool? createDepartment;
  bool? viewDepartments;
  bool? editDepartment;
  bool? deactivateDepartment;
  bool? activateDepartment;

  DepartmentPermission({
    this.access,
    this.createDepartment,
    this.viewDepartments,
    this.editDepartment,
    this.deactivateDepartment,
    this.activateDepartment,
  });

  factory DepartmentPermission.fromJson(Map<String, dynamic> json) =>
      _$DepartmentPermissionFromJson(json);
}
