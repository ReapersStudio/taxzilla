import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/service_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/vertical_permission.dart';

part 'services_permissions.g.dart';

@JsonSerializable()
class ServicesPermissions {
  ServicePermission? service;
  VerticalPermission? vertical;

  ServicesPermissions({this.service, this.vertical});

  factory ServicesPermissions.fromJson(Map<String, dynamic> json) =>
      _$ServicesPermissionsFromJson(json);
}
