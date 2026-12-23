// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_accounts_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAccountsResponse _$GetAccountsResponseFromJson(Map<String, dynamic> json) =>
    GetAccountsResponse(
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
