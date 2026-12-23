import 'package:json_annotation/json_annotation.dart';

part 'country_permission.g.dart';

@JsonSerializable()
class CountryPermission {
  bool? access;
  bool? createCountry;
  bool? viewCountries;
  bool? editCountry;
  bool? deactivateCountry;
  bool? activateCountry;

  CountryPermission({
    this.access,
    this.createCountry,
    this.viewCountries,
    this.editCountry,
    this.deactivateCountry,
    this.activateCountry,
  });

  factory CountryPermission.fromJson(Map<String, dynamic> json) =>
      _$CountryPermissionFromJson(json);
}
