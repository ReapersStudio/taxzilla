import 'package:json_annotation/json_annotation.dart';

part 'department.g.dart';

@JsonSerializable()
class Department {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final String? description;
  final String? code;
  final bool? isActive;
  final String? createdAt;
  final String? updatedAt;
  final int? totalEmployees;

  const Department({
    required this.id,
    this.name,
    this.description,
    this.code,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.totalEmployees,
  });

  factory Department.fromJson(Map<String, dynamic> json) =>
      _$DepartmentFromJson(json);
}
