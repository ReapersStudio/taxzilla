// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Service _$ServiceFromJson(Map<String, dynamic> json) => Service(
  id: json['_id'] as String,
  name: json['name'] as String?,
  description: json['description'] as String?,
  pricing: json['pricing'] == null
      ? null
      : ServicePricing.fromJson(json['pricing'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  isApproved: json['isApproved'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  vertical: json['vertical'] == null
      ? null
      : Vertical.fromJson(json['vertical'] as Map<String, dynamic>),
  dueDateType: json['dueDateType'] as String?,
  recurAt: json['recurAt'] == null
      ? null
      : RecurAt.fromJson(json['recurAt'] as Map<String, dynamic>),
  serviceFor: json['serviceFor'] as String?,
  repeatType: json['repeatType'] as String?,
  process: json['process'] == null
      ? null
      : Process.fromJson(json['process'] as Map<String, dynamic>),
  sites: (json['sites'] as List<dynamic>?)
      ?.map((e) => PasswordSite.fromJson(e as Map<String, dynamic>))
      .toList(),
  recurPeriod: json['recurPeriod'] == null
      ? null
      : RecurPeriod.fromJson(json['recurPeriod'] as Map<String, dynamic>),
  compliantServices: json['compliantServices'] == null
      ? null
      : CompliantServices.fromJson(
          json['compliantServices'] as Map<String, dynamic>,
        ),
  createdBy: json['createdBy'] as String?,
);

Map<String, dynamic> _$ServiceToJson(Service instance) => <String, dynamic>{
  '_id': instance.id,
  'name': instance.name,
  'compliantServices': instance.compliantServices,
  'createdBy': instance.createdBy,
  'description': instance.description,
  'sites': instance.sites,
  'pricing': instance.pricing,
  'isActive': instance.isActive,
  'isApproved': instance.isApproved,
  'vertical': instance.vertical,
  'repeatType': instance.repeatType,
  'serviceFor': instance.serviceFor,
  'recurAt': instance.recurAt,
  'recurPeriod': instance.recurPeriod,
  'dueDateType': instance.dueDateType,
  'process': instance.process,
  'createdAt': instance.createdAt?.toIso8601String(),
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
