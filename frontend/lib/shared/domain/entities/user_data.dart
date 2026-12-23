import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

part 'user_data.g.dart';

@JsonSerializable()
class UserData {
  @JsonKey(name: '_id')
  final String id;
  final bool? isActive;
  final User? user;
  final BaseUser? cro;
  final BaseUser? agent;
  final List<VendorType>? vendorTypes;

  const UserData({
    required this.id,
    this.agent,
    this.cro,
    this.isActive,
    this.user,
    this.vendorTypes,
  });

  factory UserData.fromJson(Map<String, dynamic> json) =>
      _$UserDataFromJson(json);
}
