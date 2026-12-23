// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'options_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OptionsPermission _$OptionsPermissionFromJson(
  Map<String, dynamic> json,
) => OptionsPermission(
  country: json['country'] == null
      ? null
      : CountryPermission.fromJson(json['country'] as Map<String, dynamic>),
  docType: json['docType'] == null
      ? null
      : DocTypePermission.fromJson(json['docType'] as Map<String, dynamic>),
  district: json['district'] == null
      ? null
      : DistrictPermission.fromJson(json['district'] as Map<String, dynamic>),
  state: json['state'] == null
      ? null
      : StatePermission.fromJson(json['state'] as Map<String, dynamic>),
  industry: json['industry'] == null
      ? null
      : IndustryPermission.fromJson(json['industry'] as Map<String, dynamic>),
  subIndustry: json['subIndustry'] == null
      ? null
      : SubIndustryPermission.fromJson(
          json['subIndustry'] as Map<String, dynamic>,
        ),
  passwordSite: json['passwordSite'] == null
      ? null
      : PasswordSitePermission.fromJson(
          json['passwordSite'] as Map<String, dynamic>,
        ),
  reason: json['reason'] == null
      ? null
      : ReasonPermission.fromJson(json['reason'] as Map<String, dynamic>),
  vendorType: json['vendorType'] == null
      ? null
      : VendorTypePermission.fromJson(
          json['vendorType'] as Map<String, dynamic>,
        ),
);
