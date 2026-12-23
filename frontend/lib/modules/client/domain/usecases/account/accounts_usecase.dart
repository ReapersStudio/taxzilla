import 'dart:typed_data';

import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class AccountsUsecase {
  Future<DataResponse<Accounts>> getAccounts({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? accountType,
    String? entityType,
    String? name,
    List<String>? agents,
    List<String>? cro,
    List<String>? clients,
    List<String>? industry,
    List<String>? subIndustry,
    int? limit,
    int? page,
  });

  Future<DataResponse<Account>> getAccountDetailsById(String id);

  Future<DataResponse<Account>> deactivateAccount(String id);

  Future<DataResponse<Account>> activateAccount(String id);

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
  });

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
  });

  Future<DataResponse> updatePicture({
    required String id,
    required Uint8List file,
    required String fileName,
    required CustomFileType fileType,
  });
}
