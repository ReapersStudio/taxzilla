// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_type_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VendorTypeData _$VendorTypeDataFromJson(Map<String, dynamic> json) =>
    VendorTypeData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => VendorType.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );
