import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/client/data/data_sources/remote/accounts_api_service.dart';
import 'package:taxzilla_app/modules/client/data/model/request/upsert_account_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_account_picture_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/repository/accounts_repository.dart';
import 'package:taxzilla_app/shared/data/data_source/profile_picture_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class AccountsRepositoryImpl implements AccountsRepository {
  final AccountsApiService _accountsApiService;
  final ProfilePictureService _profilePictureService;

  AccountsRepositoryImpl(this._accountsApiService, this._profilePictureService);

  @override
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
    int? limit,
    int? page,
    List<String>? branches,
    String? coreBusiness,
    List<String>? cro,
    int? employeeCountFrom,
    int? employeeCountTo,
    DateTime? incorporationDateFrom,
    DateTime? incorporationDateTo,
    String? managedBy,
    DateTime? managedUntilFrom,
    DateTime? managedUntilTo,
    int? turnoverFrom,
    int? turnoverTo,
  }) async {
    try {
      final response = await _accountsApiService.getAccounts(
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        accountType: accountType,
        entityType: entityType,
        name: name,
        branch: branches.isNullOrEmpty() ? null : branches!.join(','),
        coreBusiness: coreBusiness,
        cro: cro.isNullOrEmpty() ? null : cro!.join(','),
        employeeCountFrom: employeeCountFrom,
        employeeCountTo: employeeCountTo,
        incorporationDateFrom: incorporationDateFrom?.toIso8601String(),
        incorporationDateTo: incorporationDateTo?.toIso8601String(),
        managedBy: managedBy,
        managedUntilFrom: managedUntilFrom?.toIso8601String(),
        managedUntilTo: managedUntilTo?.toIso8601String(),
        turnoverFrom: turnoverFrom,
        turnoverTo: turnoverTo,
        agent: agents.isNullOrEmpty() ? null : agents!.join(','),
        client: clients.isNullOrEmpty() ? null : clients!.join(','),
        industry: industry.isNullOrEmpty() ? null : industry!.join(','),
        subIndustry:
            subIndustry.isNullOrEmpty() ? null : subIndustry!.join(','),
        limit: limit,
        page: page,
      );

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Account>> createAccount(
      UpsertAccountRequest request) async {
    try {
      final response = await _accountsApiService.createAccount(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Account>> activateAccount(String id) async {
    try {
      final response = await _accountsApiService.activateAccount(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Account>> deactivateAccount(String id) async {
    try {
      final response = await _accountsApiService.deactivateAccount(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Account>> getAccountDetailsById(String id) async {
    try {
      final response = await _accountsApiService.getAccountById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Account>> updateAccount(
      {required String id, required UpsertAccountRequest request}) async {
    try {
      final response = await _accountsApiService.updateAccount(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updatePicture(
      {required UpdateAccountPictureRequest request}) async {
    try {
      return await _profilePictureService.updateAccountPicture(request);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
