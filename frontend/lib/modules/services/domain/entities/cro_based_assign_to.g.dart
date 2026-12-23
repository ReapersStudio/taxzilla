// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cro_based_assign_to.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CroBasedAssignTo _$CroBasedAssignToFromJson(Map<String, dynamic> json) =>
    CroBasedAssignTo(
      id: json['_id'] as String?,
      cro: json['cro'] == null
          ? null
          : BaseUser.fromJson(json['cro'] as Map<String, dynamic>),
      pro: json['pro'] == null
          ? null
          : BaseUser.fromJson(json['pro'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CroBasedAssignToToJson(CroBasedAssignTo instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'cro': instance.cro,
      'pro': instance.pro,
    };
