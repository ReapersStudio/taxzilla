// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enquiries.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Enquiries _$EnquiriesFromJson(Map<String, dynamic> json) => Enquiries(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => Enquiry.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
);
