import 'package:json_annotation/json_annotation.dart';

part 'password_site_permission.g.dart';

@JsonSerializable()
class PasswordSitePermission {
  bool? access;
  bool? createPasswordSite;
  bool? viewPasswordSites;
  bool? editPasswordSite;
  bool? deactivatePasswordSite;
  bool? activatePasswordSite;

  PasswordSitePermission({
    this.access,
    this.createPasswordSite,
    this.viewPasswordSites,
    this.editPasswordSite,
    this.deactivatePasswordSite,
    this.activatePasswordSite,
  });

  factory PasswordSitePermission.fromJson(Map<String, dynamic> json) =>
      _$PasswordSitePermissionFromJson(json);
}
