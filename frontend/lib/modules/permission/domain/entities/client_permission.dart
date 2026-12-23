import 'package:json_annotation/json_annotation.dart';

part 'client_permission.g.dart';

@JsonSerializable()
class ClientPermission {
  bool? access;
  bool? createClient;
  bool? viewClients;
  bool? editClient;
  bool? deactivateClient;
  bool? activateClient;

  ClientPermission({
    this.access,
    this.createClient,
    this.viewClients,
    this.editClient,
    this.deactivateClient,
    this.activateClient,
  });

  factory ClientPermission.fromJson(Map<String, dynamic> json) =>
      _$ClientPermissionFromJson(json);
}
