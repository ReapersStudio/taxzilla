import 'package:json_annotation/json_annotation.dart';

part 'account_permission.g.dart';

@JsonSerializable()
class AccountPermission {
  bool? access;
  bool? createAccount;
  bool? viewAccounts;
  bool? editAccount;
  bool? deactivateAccount;
  bool? activateAccount;

  AccountPermission({
    this.access,
    this.createAccount,
    this.viewAccounts,
    this.editAccount,
    this.deactivateAccount,
    this.activateAccount,
  });

  factory AccountPermission.fromJson(Map<String, dynamic> json) =>
      _$AccountPermissionFromJson(json);
}
