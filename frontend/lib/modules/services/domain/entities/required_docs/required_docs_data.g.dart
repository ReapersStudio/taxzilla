// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'required_docs_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequiredDocsData _$RequiredDocsDataFromJson(Map<String, dynamic> json) =>
    RequiredDocsData(
      id: json['_id'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      documents: (json['documents'] as List<dynamic>?)
          ?.map((e) => RequiredDoc.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      updatedBy: json['updatedBy'] as String?,
    );
