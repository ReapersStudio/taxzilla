// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sales_permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SalesPermissions _$SalesPermissionsFromJson(Map<String, dynamic> json) =>
    SalesPermissions(
      enquiry: json['enquiry'] == null
          ? null
          : EnquiryPermission.fromJson(json['enquiry'] as Map<String, dynamic>),
    );
