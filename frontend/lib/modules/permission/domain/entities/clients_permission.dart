import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/account_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/client_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/document_permission.dart';

part 'clients_permission.g.dart';

@JsonSerializable()
class ClientsPermission {
  AccountPermission? account;
  ClientPermission? client;
  DocumentPermission? document;

  ClientsPermission({
    this.client,
    this.account,
    this.document,
  });

  factory ClientsPermission.fromJson(Map<String, dynamic> json) =>
      _$ClientsPermissionFromJson(json);
}
