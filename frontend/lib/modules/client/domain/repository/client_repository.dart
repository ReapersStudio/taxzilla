import 'package:taxzilla_app/modules/client/data/model/request/convert_to_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/create_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_client_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class ClientRepository {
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

  Future<DataResponse> deactivateClient(String id);

  Future<DataResponse> activateClient(String id);

  Future<DataResponse> createClientForUser(ConvertToClientRequest request);

  Future<DataResponse> createClient({required CreateClientRequest request});

  Future<DataResponse> updateClient(
      {required String id, required UpdateClientRequest request});

  Future<DataResponse<Accounts>> getAccountsOfClient(String id);
}
