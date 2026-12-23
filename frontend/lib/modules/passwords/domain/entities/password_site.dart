import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'password_site.g.dart';

@JsonSerializable()
class PasswordSite {
  @JsonKey(name: '_id')
  String id;
  BaseUser? createdBy;
  int? expiresInDays;
  bool? isActive;
  String? title;
  String? url;
  DateTime? createdAt;
  DateTime? updatedAt;
  BaseUser? updatedBy;
  String? favIcon;

  PasswordSite({
    required this.id,
    this.createdBy,
    this.expiresInDays,
    this.isActive,
    this.title,
    this.url,
    this.createdAt,
    this.updatedAt,
    this.updatedBy,
    this.favIcon,
  });

  factory PasswordSite.fromJson(Map<String, dynamic> json) =>
      _$PasswordSiteFromJson(json);

  LabeledDropdownValue toLabeledDropdownValue() => LabeledDropdownValue(
        id: id,
        profile: favIcon,
        name: title,
      );
}
