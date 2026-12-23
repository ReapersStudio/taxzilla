// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_document_download_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetDocumentDownloadLink _$GetDocumentDownloadLinkFromJson(
  Map<String, dynamic> json,
) =>
    GetDocumentDownloadLink(
        data: json['data'] as String?,
        message: json['message'],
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
