import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/country_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/district_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/doc_type_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/industry_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/password_site_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/reason_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/state_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/sub_industry_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/vendor_type_permission.dart';

part 'options_permission.g.dart';

@JsonSerializable()
class OptionsPermission {
  CountryPermission? country;
  DistrictPermission? district;
  DocTypePermission? docType;
  IndustryPermission? industry;
  PasswordSitePermission? passwordSite;
  ReasonPermission? reason;
  StatePermission? state;
  SubIndustryPermission? subIndustry;
  VendorTypePermission? vendorType;

  OptionsPermission({
    this.country,
    this.docType,
    this.district,
    this.state,
    this.industry,
    this.subIndustry,
    this.passwordSite,
    this.reason,
    this.vendorType,
  });

  factory OptionsPermission.fromJson(Map<String, dynamic> json) =>
      _$OptionsPermissionFromJson(json);
}
