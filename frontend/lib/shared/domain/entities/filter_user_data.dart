import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';

class FilterUserData {
  final String id;
  final String name;
  final String? info;
  final String? profilePicture;
  final UserType? userType;
  final IconData? iconData;
  final BaseUser? cro;
  final BaseUser? agent;
  final User? user;

  FilterUserData({
    required this.id,
    required this.name,
    this.info,
    this.profilePicture,
    this.userType = UserType.employee,
    this.iconData,
    this.cro,
    this.agent,
    this.user,
  });

  factory FilterUserData.fromBaseUser(BaseUser user) => FilterUserData(
        id: user.id,
        name: user.name.fullName,
        profilePicture: user.profilePicture,
        userType: UserType.employee,
      );

  LabeledDropdownValue toLabeledDropdownValue() => LabeledDropdownValue(
        id: id,
        profile: profilePicture,
        name: name,
        userType: userType,
        info: info,
        iconData: iconData,
      );

  factory FilterUserData.fromJson(Map<String, dynamic> json) => FilterUserData(
        id: json['id'],
        name: json['name'],
        info: json['info'],
        profilePicture: json['profilePicture'],
        iconData: json['iconData'],
        cro: json['cro'],
        agent: json['agent'],
        user: json['user'],
      );
  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'info': info,
        'profilePicture': profilePicture,
      };
}

extension FilterEmployeeDataConvertor on Employee? {
  FilterUserData? get toFilterUserData => this == null
      ? null
      : FilterUserData(
          id: this!.id,
          name: this!.user?.name?.fullName ?? '',
          info: this!.user?.contactNumber?.number == null
              ? null
              : '+${this!.user?.contactNumber!.countryCode} ${this!.user!.contactNumber!.number!}',
          profilePicture: this!.user?.profilePicture,
          userType: UserType.employee,
          user: this!.user,
        );
}

extension FilterUserDataConvertor on List<UserData> {
  List<FilterUserData> toFilterUserData(UserType type) {
    if (isNullOrEmpty()) return [];

    List<FilterUserData> data = [];

    for (UserData userData in this) {
      data.add(
        FilterUserData(
          id: userData.id,
          name: userData.user?.name?.fullName ?? '',
          profilePicture: userData.user?.profilePicture,
          info: userData.user?.contactNumber?.number == null
              ? null
              : '+${userData.user!.contactNumber!.countryCode} ${userData.user!.contactNumber!.number!}',
          userType: userData.user?.userType ?? type,
          cro: userData.cro,
          agent: userData.agent,
          user: userData.user,
        ),
      );
    }

    return data;
  }
}

extension FilterUserDataConvertorOnUsers on List<User>? {
  List<FilterUserData> toFilterUserData() {
    if (isNullOrEmpty()) return [];

    List<FilterUserData> data = [];

    for (User user in this!) {
      data.add(
        FilterUserData(
          id: user.id,
          name: user.name?.fullName ?? '',
          profilePicture: user.profilePicture,
          userType: user.userType,
          info: user.contactNumber?.number == null
              ? null
              : '+${user.contactNumber!.countryCode} ${user.contactNumber!.number!}',
          user: user,
        ),
      );
    }

    return data;
  }
}

extension FilterUserDataConvertorOnAccounts on List<Account> {
  List<FilterUserData> toFilterUserData() {
    if (isNullOrEmpty()) return [];

    List<FilterUserData> data = [];

    for (Account account in this) {
      data.add(
        FilterUserData(
          id: account.id,
          name: account.name ?? '',
          profilePicture: account.picture,
          cro: account.cro,
          agent: account.agent,
          userType: UserType.client,
          iconData: account.accountType?.toAccountTypeIcon(),
          info: account.contactNumbers?.isNotNullOrEmpty() ?? false
              ? null
              : '+${account.contactNumbers![0].countryCode} ${account.contactNumbers![0].number!}',
        ),
      );
    }

    return data;
  }
}
