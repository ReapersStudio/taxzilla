// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_sites_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordSitesData _$PasswordSitesDataFromJson(Map<String, dynamic> json) =>
    PasswordSitesData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => PasswordSite.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );
