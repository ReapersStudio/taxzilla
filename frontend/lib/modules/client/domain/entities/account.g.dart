// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Account _$AccountFromJson(Map<String, dynamic> json) => Account(
  id: json['_id'] as String,
  name: json['name'] as String?,
  contactNumbers: (json['contactNumbers'] as List<dynamic>?)
      ?.map((e) => ContactNumber.fromJson(e as Map<String, dynamic>))
      .toList(),
  accountType: json['accountType'] as String?,
  entityType: json['entityType'] as String?,
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  primaryEmail: json['primaryEmail'] as String?,
  industry: json['industry'] == null
      ? null
      : Industry.fromJson(json['industry'] as Map<String, dynamic>),
  subIndustry: json['subIndustry'] == null
      ? null
      : SubIndustry.fromJson(json['subIndustry'] as Map<String, dynamic>),
  cinNo: json['cinNo'] as String?,
  aadharNo: (json['aadharNo'] as num?)?.toInt(),
  panNo: json['panNo'] as String?,
  cro: json['cro'] == null
      ? null
      : BaseUser.fromJson(json['cro'] as Map<String, dynamic>),
  agent: json['agent'] == null
      ? null
      : BaseUser.fromJson(json['agent'] as Map<String, dynamic>),
  incorporationDate: json['incorporationDate'] == null
      ? null
      : DateTime.parse(json['incorporationDate'] as String),
  employeeCount: (json['employeeCount'] as num?)?.toInt(),
  turnOver: (json['turnOver'] as num?)?.toInt(),
  picture: json['picture'] as String?,
  managedBy: json['managedBy'] as String?,
  coreBusiness: (json['coreBusiness'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
);
