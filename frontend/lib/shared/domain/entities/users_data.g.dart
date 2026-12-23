// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UsersData _$UsersDataFromJson(Map<String, dynamic> json) => UsersData(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => UserData.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num?)?.toInt(),
  page: (json['page'] as num?)?.toInt(),
  limit: (json['limit'] as num?)?.toInt(),
);
