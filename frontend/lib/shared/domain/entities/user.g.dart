// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
  id: json['_id'] as String,
  address: json['address'] == null
      ? null
      : Address.fromJson(json['address'] as Map<String, dynamic>),
  contactNumber: json['contactNumber'] == null
      ? null
      : ContactNumber.fromJson(json['contactNumber'] as Map<String, dynamic>),
  email: json['email'] as String?,
  gender: json['gender'] as String?,
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  isAgent: json['isAgent'] as bool?,
  isClient: json['isClient'] as bool?,
  isEmployee: json['isEmployee'] as bool?,
  isRegistered: json['isRegistered'] as bool?,
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  referredBy: json['referredBy'] == null
      ? null
      : BaseUser.fromJson(json['referredBy'] as Map<String, dynamic>),
  profilePicture: json['profilePicture'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  isJobSeeker: json['isJobSeeker'] as bool?,
  isVendor: json['isVendor'] as bool?,
  registrationStatus: json['registrationStatus'] as String?,
  dob: json['dob'] == null ? null : DateTime.parse(json['dob'] as String),
  isEmailVerified: json['isEmailVerified'] as bool?,
  isPhoneNumberVerified: json['isPhoneNumberVerified'] as bool?,
);
