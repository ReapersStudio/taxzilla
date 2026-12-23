import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/agent_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/vendor_permission.dart';

part 'external_permission.g.dart';

@JsonSerializable()
class ExternalPermission {
  AgentPermission? agent;
  VendorPermission? vendor;

  ExternalPermission({this.agent, this.vendor});

  factory ExternalPermission.fromJson(Map<String, dynamic> json) =>
      _$ExternalPermissionFromJson(json);
}
