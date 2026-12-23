// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Address _$AddressFromJson(Map<String, dynamic> json) => Address(
  line1: json['line1'] as String?,
  line2: json['line2'] as String?,
  doorNo: json['doorNo'] as String?,
  floor: json['floor'] as String?,
  landMark: json['landMark'] as String?,
  district: json['district'] as String?,
  state: json['state'] as String?,
  country: json['country'] as String?,
  pincode: (json['pincode'] as num?)?.toInt(),
  id: json['_id'] as String?,
);

Map<String, dynamic> _$AddressToJson(Address instance) => <String, dynamic>{
  'line1': instance.line1,
  'line2': instance.line2,
  'doorNo': instance.doorNo,
  'floor': instance.floor,
  'landMark': instance.landMark,
  'district': instance.district,
  'state': instance.state,
  'country': instance.country,
  'pincode': instance.pincode,
  '_id': instance.id,
};
