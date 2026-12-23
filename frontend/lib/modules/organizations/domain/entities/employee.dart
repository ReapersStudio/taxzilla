import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'employee.g.dart';

@JsonSerializable()
class Employee {
  @JsonKey(name: '_id')
  final String id;
  final Branch? branch;
  final Department? department;
  final Designation? designation;
  final String? email;
  final String? employeeId;
  final bool? isActive;
  final DateTime? joinedOn;
  final User? user;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Employee({
    required this.id,
    this.branch,
    this.department,
    this.designation,
    this.email,
    this.employeeId,
    this.isActive,
    this.joinedOn,
    this.user,
    this.createdAt,
    this.updatedAt,
  });

  factory Employee.fromJson(Map<String, dynamic> json) =>
      _$EmployeeFromJson(json);
}
