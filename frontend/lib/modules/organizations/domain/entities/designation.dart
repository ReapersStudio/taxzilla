import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';

part 'designation.g.dart';

@JsonSerializable()
class Designation {
  @JsonKey(name: '_id')
  final String id;
  final String? name;
  final bool? isActive;
  final Permissions? permissions;
  final String? createdAt;
  final String? updatedAt;
  final int? totalEmployees;

  const Designation({
    required this.id,
    this.name,
    this.isActive,
    this.permissions,
    this.createdAt,
    this.updatedAt,
    this.totalEmployees,
  });

  factory Designation.fromJson(Map<String, dynamic> json) =>
      _$DesignationFromJson(json);
}
