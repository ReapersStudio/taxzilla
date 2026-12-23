// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configs.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Configs _$ConfigsFromJson(Map<String, dynamic> json) =>
    Configs(
        id: json['_id'] as String?,
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt'] as String),
        quoteOfTheDay: json['quoteOfTheDay'] as String?,
        createdAt: json['createdAt'] == null
            ? null
            : DateTime.parse(json['createdAt'] as String),
        enquiriesPrefix: json['enquiriesPrefix'] as String?,
        jobsPrefix: json['jobsPrefix'] as String?,
        roles: json['roles'] == null
            ? null
            : Roles.fromJson(json['roles'] as Map<String, dynamic>),
        tasksPrefix: json['tasksPrefix'] as String?,
      )
      ..tasksStatus = (json['tasksStatus'] as List<dynamic>?)
          ?.map((e) => JobStatus.fromJson(e as Map<String, dynamic>))
          .toList();
