// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_type.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VendorType _$VendorTypeFromJson(Map<String, dynamic> json) => VendorType(
  id: json['_id'] as String,
  name: json['name'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  totalVendors: (json['totalVendors'] as num?)?.toInt(),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  isActive: json['isActive'] as bool?,
);
