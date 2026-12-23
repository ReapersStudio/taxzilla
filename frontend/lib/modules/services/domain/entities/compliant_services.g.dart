// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compliant_services.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompliantServices _$CompliantServicesFromJson(Map<String, dynamic> json) =>
    CompliantServices(
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => Service.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedBy: json['updatedBy'] == null
          ? null
          : BaseUser.fromJson(json['updatedBy'] as Map<String, dynamic>),
      updatedOn: json['updatedOn'] == null
          ? null
          : DateTime.parse(json['updatedOn'] as String),
    );
