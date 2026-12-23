import 'dart:typed_data';

import 'package:taxzilla_app/modules/client/data/model/request/upsert_account_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_account_picture_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/repository/accounts_repository.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class AccountsUsecaseImpl implements AccountsUsecase {
  final AccountsRepository _accountsRepository;

  AccountsUsecaseImpl(this._accountsRepository);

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
    List<String>? cro,
    int? limit,
    int? page,
  }) async {
    return await _accountsRepository.getAccounts(
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
      accountType: accountType,
      clients: clients,
      entityType: entityType,
      industry: industry,
      subIndustry: subIndustry,
      agents: agents,
      cro: cro,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
  Future<DataResponse<Account>> createAccount({
    int? aadharNo,
    required String accountType,
    int? countryCode,
    int? number,
    bool? isPrimary,
    bool? isWhatsApp,
    String? cinNo,
    required String clientId,
    int? employeeCount,
    String? entityType,
    DateTime? incorporationDate,
    String? industry,
    required String name,
    String? panNo,
    String? primaryEmail,
    String? subIndustry,
    int? turnOver,
    String? agent,
    String? cro,
    String? branch,
    List<CoreBusiness>? coreBusiness,
  }) async {
    UpsertAccountRequest request = UpsertAccountRequest(
      aadharNo: aadharNo,
      accountType: accountType,
      contactNumbers: [
        ContactNumber(
          countryCode: countryCode,
          number: number,
          isWhatsApp: isWhatsApp,
          isPrimary: isPrimary,
        )
      ],
      cinNo: cinNo,
      clientId: clientId,
      employeeCount: employeeCount,
      entityType: entityType,
      incorporationDate: incorporationDate,
      industry: industry,
      name: name,
      panNo: panNo,
      primaryEmail: primaryEmail,
      subIndustry: subIndustry,
      turnOver: turnOver,
      agent: agent,
      cro: cro,
      coreBusiness: coreBusiness,
      branch: branch,
    );

    return await _accountsRepository.createAccount(request);
  }

  @override
  Future<DataResponse<Account>> deactivateAccount(String id) async {
    return await _accountsRepository.deactivateAccount(id);
  }

  @override
  Future<DataResponse<Account>> activateAccount(String id) async {
    return await _accountsRepository.activateAccount(id);
  }

  @override
  Future<DataResponse<Account>> getAccountDetailsById(String id) async {
    return await _accountsRepository.getAccountDetailsById(id);
  }

  @override
  Future<DataResponse<Account>> updateAccount({
    required String id,
    int? aadharNo,
    required String accountType,
    int? countryCode,
    int? number,
    bool? isPrimary,
    bool? isWhatsApp,
    String? cinNo,
    String? clientId,
    int? employeeCount,
    String? entityType,
    DateTime? incorporationDate,
    String? industry,
    required String name,
    String? panNo,
    String? primaryEmail,
    String? subIndustry,
    int? turnOver,
    String? agent,
    String? cro,
    String? branch,
    required List<CoreBusiness> coreBusiness,
  }) async {
    UpsertAccountRequest request = UpsertAccountRequest(
      clientId: clientId,
      coreBusiness: coreBusiness,
      branch: branch,
      aadharNo: aadharNo,
      accountType: accountType,
      contactNumbers: [
        ContactNumber(
          countryCode: countryCode,
          number: number,
          isWhatsApp: isWhatsApp,
          isPrimary: isPrimary,
        )
      ],
      cinNo: cinNo,
      employeeCount: employeeCount,
      entityType: entityType,
      incorporationDate: incorporationDate,
      industry: industry,
      name: name,
      panNo: panNo,
      primaryEmail: primaryEmail,
      subIndustry: subIndustry,
      turnOver: turnOver,
      agent: agent,
      cro: cro,
    );

    return await _accountsRepository.updateAccount(id: id, request: request);
  }

  @override
  Future<DataResponse> updatePicture({
    required String id,
    required Uint8List file,
    required String fileName,
    required CustomFileType fileType,
  }) async {
    UpdateAccountPictureRequest request = UpdateAccountPictureRequest(
      id: id,
      file: file,
      fileName: fileName,
      fileType: fileType,
    );

    return await _accountsRepository.updatePicture(request: request);
  }
}
