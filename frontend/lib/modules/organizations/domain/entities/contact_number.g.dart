// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_number.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactNumber _$ContactNumberFromJson(Map<String, dynamic> json) =>
    ContactNumber(
      countryCode: (json['countryCode'] as num?)?.toInt(),
      number: (json['number'] as num?)?.toInt(),
      isPrimary: json['isPrimary'] as bool?,
      isWhatsApp: json['isWhatsApp'] as bool?,
      id: json['_id'] as String?,
    );

Map<String, dynamic> _$ContactNumberToJson(ContactNumber instance) =>
    <String, dynamic>{
      'countryCode': instance.countryCode,
      'number': instance.number,
      'isPrimary': instance.isPrimary,
      'isWhatsApp': instance.isWhatsApp,
      '_id': instance.id,
    };
