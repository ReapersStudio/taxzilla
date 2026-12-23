// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_accounts_of_client_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAccountsOfClientResponse _$GetAccountsOfClientResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetAccountsOfClientResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Accounts.fromJson(json['data'] as Map<String, dynamic>),
      )
      ..status = $enumDecodeNullable(_$StatusEnumMap, json['status'])
      ..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
