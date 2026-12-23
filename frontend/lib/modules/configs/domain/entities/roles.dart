import 'package:json_annotation/json_annotation.dart';

part 'roles.g.dart';

@JsonSerializable(createToJson: true)
class Roles {
  String? cro;
  String? admin;

  Roles({this.cro, this.admin});

  factory Roles.fromJson(Map<String, dynamic> json) => _$RolesFromJson(json);

  Map<String, dynamic> toJson() => _$RolesToJson(this);
}
