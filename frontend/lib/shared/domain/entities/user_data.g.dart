// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserData _$UserDataFromJson(Map<String, dynamic> json) => UserData(
  id: json['_id'] as String,
  agent: json['agent'] == null
      ? null
      : BaseUser.fromJson(json['agent'] as Map<String, dynamic>),
  cro: json['cro'] == null
      ? null
      : BaseUser.fromJson(json['cro'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  vendorTypes: (json['vendorTypes'] as List<dynamic>?)
      ?.map((e) => VendorType.fromJson(e as Map<String, dynamic>))
      .toList(),
);
