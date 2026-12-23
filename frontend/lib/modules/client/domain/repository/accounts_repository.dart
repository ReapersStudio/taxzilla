import 'package:taxzilla_app/modules/client/data/model/request/upsert_account_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_account_picture_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class AccountsRepository {
  Future<DataResponse<Accounts>> getAccounts({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? accountType,
    String? entityType,
    String? name,
    List<String>? agents,
    List<String>? clients,
    List<String>? industry,
    List<String>? subIndustry,
    List<String>? cro,
    int? limit,
    int? page,
  });

  Future<DataResponse<Account>> getAccountDetailsById(String id);

  Future<DataResponse<Account>> deactivateAccount(String id);

  Future<DataResponse<Account>> activateAccount(String id);

  Future<DataResponse<Account>> createAccount(UpsertAccountRequest request);

  Future<DataResponse<Account>> updateAccount(
      {required String id, required UpsertAccountRequest request});

  Future<DataResponse> updatePicture(
      {required UpdateAccountPictureRequest request});
}
