// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Metadata _$MetadataFromJson(Map<String, dynamic> json) => Metadata(
  httpStatusCode: (json['httpStatusCode'] as num?)?.toInt(),
  requestId: json['requestId'] as String?,
  attempts: (json['attempts'] as num?)?.toInt(),
  totalRetryDelay: (json['totalRetryDelay'] as num?)?.toInt(),
);
