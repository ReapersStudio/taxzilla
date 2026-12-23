// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vendor _$VendorFromJson(Map<String, dynamic> json) =>
    Vendor(
        id: json['_id'] as String,
        name: json['name'] == null
            ? null
            : Name.fromJson(json['name'] as Map<String, dynamic>),
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt'] as String),
        isActive: json['isActive'] as bool?,
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt'] as String),
        profilePicture: json['profilePicture'] as String?,
        email: json['email'] as String?,
        contactNumber: json['contactNumber'] == null
            ? null
            : ContactNumber.fromJson(
                json['contactNumber'] as Map<String, dynamic>,
              ),
        vendorType: json['vendorType'] == null
            ? null
            : VendorType.fromJson(json['vendorType'] as Map<String, dynamic>),
      )
      ..createdBy = json['createdBy'] == null
          ? null
          : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>);
