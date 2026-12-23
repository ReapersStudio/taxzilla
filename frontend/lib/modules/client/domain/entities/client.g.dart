// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Client _$ClientFromJson(Map<String, dynamic> json) => Client(
  id: json['_id'] as String,
  isActive: json['isActive'] as bool?,
  user: json['user'] == null
      ? null
      : User.fromJson(json['user'] as Map<String, dynamic>),
  agent: json['agent'] == null
      ? null
      : Agent.fromJson(json['agent'] as Map<String, dynamic>),
  cro: json['cro'] == null
      ? null
      : BaseUser.fromJson(json['cro'] as Map<String, dynamic>),
);
