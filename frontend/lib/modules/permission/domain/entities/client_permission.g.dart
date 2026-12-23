// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClientPermission _$ClientPermissionFromJson(Map<String, dynamic> json) =>
    ClientPermission(
      access: json['access'] as bool?,
      createClient: json['createClient'] as bool?,
      viewClients: json['viewClients'] as bool?,
      editClient: json['editClient'] as bool?,
      deactivateClient: json['deactivateClient'] as bool?,
      activateClient: json['activateClient'] as bool?,
    );
