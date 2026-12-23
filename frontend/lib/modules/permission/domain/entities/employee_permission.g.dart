// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeePermission _$EmployeePermissionFromJson(Map<String, dynamic> json) =>
    EmployeePermission(
      access: json['access'] as bool?,
      createEmployee: json['createEmployee'] as bool?,
      viewEmployees: json['viewEmployees'] as bool?,
      editEmployee: json['editEmployee'] as bool?,
      deactivateEmployee: json['deactivateEmployee'] as bool?,
      activateEmployee: json['activateEmployee'] as bool?,
      editEmployeePermissions: json['editEmployeePermissions'] as bool?,
      viewEmployeePermissions: json['viewEmployeePermissions'] as bool?,
    );
