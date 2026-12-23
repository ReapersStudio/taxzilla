import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';

part 'password_sites_data.g.dart';

@JsonSerializable()
class PasswordSitesData {
  List<PasswordSite>? items;
  int? total;
  int? page;
  int? limit;

  PasswordSitesData({this.items, this.total, this.page, this.limit});

  factory PasswordSitesData.fromJson(Map<String, dynamic> json) =>
      _$PasswordSitesDataFromJson(json);
}
