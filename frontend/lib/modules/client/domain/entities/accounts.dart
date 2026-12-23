import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';

part 'accounts.g.dart';

@JsonSerializable()
class Accounts {
  @JsonKey(name: 'items')
  List<Account>? accounts;
  int? total;
  int? page;
  int? limit;

  Accounts({this.accounts, this.total, this.page, this.limit});

  factory Accounts.fromJson(Map<String, dynamic> json) =>
      _$AccountsFromJson(json);
}
