import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_accounts_of_client_response.g.dart';

@JsonSerializable()
class GetAccountsOfClientResponse extends DataResponse<Accounts> {
  GetAccountsOfClientResponse({
    super.message,
    super.data,
  });

  factory GetAccountsOfClientResponse.fromJson(Map<String, dynamic> json) =>
      _$GetAccountsOfClientResponseFromJson(json);
}
