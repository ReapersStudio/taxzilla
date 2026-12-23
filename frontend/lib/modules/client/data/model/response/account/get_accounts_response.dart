import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_accounts_response.g.dart';

@JsonSerializable()
class GetAccountsResponse extends DataResponse<Accounts> {
  GetAccountsResponse({
    super.message,
    super.data,
  });

  factory GetAccountsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAccountsResponseFromJson(json);
}
