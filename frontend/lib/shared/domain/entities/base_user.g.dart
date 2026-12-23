// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseUser _$BaseUserFromJson(Map<String, dynamic> json) => BaseUser(
  id: json['_id'] as String,
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  profilePicture: json['profilePicture'] as String?,
);

Map<String, dynamic> _$BaseUserToJson(BaseUser instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'profilePicture': instance.profilePicture,
};
