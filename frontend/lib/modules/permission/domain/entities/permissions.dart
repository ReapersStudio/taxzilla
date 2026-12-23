import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/clients_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/external_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/options_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/organization_permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/sales_permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/services_permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/work_permissions.dart';

part 'permissions.g.dart';

@JsonSerializable()
class Permissions {
  @JsonKey(name: '_id')
  String? id;
  ClientsPermission? clients;
  ExternalPermission? external;
  OptionsPermission? options; 
  OrganizationPermissions? organization;
  SalesPermissions? sales;
  ServicesPermissions? services;
  WorkPermissions? work;
  DateTime? createdAt;
  DateTime? updatedAt;

  Permissions({
    required this.id,
    this.organization,
    this.services,
    this.clients,
    this.external,
    this.options,
    this.createdAt,
    this.updatedAt,
    this.sales,
    this.work,
  });

  factory Permissions.fromJson(Map<String, dynamic> json) =>
      _$PermissionsFromJson(json);
}
