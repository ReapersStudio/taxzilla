// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_doc_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetDocTypeResponse _$GetDocTypeResponseFromJson(Map<String, dynamic> json) =>
    GetDocTypeResponse(
        message: json['message'],
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => DocType.fromJson(e as Map<String, dynamic>))
            .toList(),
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
