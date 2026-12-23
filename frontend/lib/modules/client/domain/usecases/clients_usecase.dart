import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class ClientsUsecase {
  Future<DataResponse<UsersData>> getClients({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? createdBy,
    List<String>? referredBy,
    List<String>? cro,
    List<String>? agents,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  });

  Future<DataResponse<Client>> getClientDetailsById(String id);

  Future<DataResponse<Accounts>> getAccountsOfClient(String id);

  Future<DataResponse> deactivateClient(String id);

  Future<DataResponse> activateClient(String id);

  Future<DataResponse> createClientForUser({
    required String userId,
    required String accountType,
    required String? businessName,
  });

  Future<DataResponse> createClient({
    required String firstName,
    required String middleName,
    required String lastName,
    String? email,
    required String accountType,
    required String? businessName,
    required int countryCode,
    required int number,
    required bool isPrimary,
    required bool isWhatsApp,
    String? agent,
    String? cro,
    String? referredBy,
  });

  Future<DataResponse> updateClient({
    required String id,
    String? agent,
    String? cro,
  });
}
