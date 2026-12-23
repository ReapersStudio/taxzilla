// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_pricing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicePricing _$ServicePricingFromJson(Map<String, dynamic> json) =>
    ServicePricing(
      fees: (json['fees'] as List<dynamic>?)
          ?.map((e) => Price.fromJson(e as Map<String, dynamic>))
          .toList(),
      serviceCharge: json['serviceCharge'] == null
          ? null
          : Price.fromJson(json['serviceCharge'] as Map<String, dynamic>),
      totalAmount: json['totalAmount'] == null
          ? null
          : Price.fromJson(json['totalAmount'] as Map<String, dynamic>),
      updatedBy: json['updatedBy'] == null
          ? null
          : BaseUser.fromJson(json['updatedBy'] as Map<String, dynamic>),
      updatedOn: json['updatedOn'] == null
          ? null
          : DateTime.parse(json['updatedOn'] as String),
    );
