// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'required_doc.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequiredDoc _$RequiredDocFromJson(Map<String, dynamic> json) => RequiredDoc(
  docType: json['docType'] == null
      ? null
      : DocType.fromJson(json['docType'] as Map<String, dynamic>),
  note: json['note'] as String?,
  isMandatory: json['isMandatory'] as bool?,
);
