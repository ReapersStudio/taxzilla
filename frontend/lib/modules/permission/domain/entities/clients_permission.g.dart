// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clients_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClientsPermission _$ClientsPermissionFromJson(Map<String, dynamic> json) =>
    ClientsPermission(
      client: json['client'] == null
          ? null
          : ClientPermission.fromJson(json['client'] as Map<String, dynamic>),
      account: json['account'] == null
          ? null
          : AccountPermission.fromJson(json['account'] as Map<String, dynamic>),
      document: json['document'] == null
          ? null
          : DocumentPermission.fromJson(
              json['document'] as Map<String, dynamic>,
            ),
    );
