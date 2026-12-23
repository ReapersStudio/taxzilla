import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

part 'account.g.dart';

@JsonSerializable()
class Account {
  @JsonKey(name: '_id')
  String id;
  String? name;
  List<ContactNumber>? contactNumbers;
  String? accountType;
  String? entityType;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? primaryEmail;
  Industry? industry;
  SubIndustry? subIndustry;
  String? cinNo;
  List<String>? coreBusiness;
  int? aadharNo;
  String? panNo;
  BaseUser? cro;
  BaseUser? agent;
  BaseUser? createdBy;
  DateTime? incorporationDate;
  int? employeeCount;
  int? turnOver;
  String? picture;
  String? managedBy;

  Account({
    required this.id,
    this.name,
    this.contactNumbers,
    this.accountType,
    this.entityType,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.primaryEmail,
    this.industry,
    this.subIndustry,
    this.cinNo,
    this.aadharNo,
    this.panNo,
    this.cro,
    this.agent,
    this.incorporationDate,
    this.employeeCount,
    this.turnOver,
    this.picture,
    this.managedBy,
    this.coreBusiness,
    this.createdBy,
  });

  factory Account.fromJson(Map<String, dynamic> json) =>
      _$AccountFromJson(json);

  FilterUserData toFilterUserData() => FilterUserData(
        id: id,
        name: name ?? '',
        profilePicture: picture,
        userType: UserType.client,
        cro: cro,
      );
}
