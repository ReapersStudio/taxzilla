// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Price _$PriceFromJson(Map<String, dynamic> json) => Price(
  name: json['name'] as String?,
  currency: json['currency'] as String?,
  originalAmount: (json['originalAmount'] as num?)?.toInt(),
  currentAmount: (json['currentAmount'] as num?)?.toInt(),
  discountName: json['discountName'] as String?,
  gst: (json['gst'] as num?)?.toInt(),
  isGstIncluded: json['isGstIncluded'] as bool?,
);

Map<String, dynamic> _$PriceToJson(Price instance) => <String, dynamic>{
  'name': instance.name,
  'currency': instance.currency,
  'originalAmount': instance.originalAmount,
  'currentAmount': instance.currentAmount,
  'discountName': instance.discountName,
  'gst': instance.gst,
  'isGstIncluded': instance.isGstIncluded,
};
