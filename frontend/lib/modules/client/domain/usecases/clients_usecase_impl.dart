import 'package:taxzilla_app/modules/client/data/model/request/convert_to_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/create_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_client_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/modules/client/domain/repository/client_repository.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class ClientsUsecaseImpl implements ClientsUsecase {
  final ClientRepository _clientRepository;

  ClientsUsecaseImpl(this._clientRepository);

  @override
  Future<DataResponse> activateClient(String id) async {
    return await _clientRepository.activateClient(id);
  }

  @override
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
  }) async {
    CreateClientRequest request = CreateClientRequest(
      name: Name(
        first: firstName,
        middle: middleName,
        last: lastName,
      ),
      email: email,
      accountType: accountType,
      businessName: businessName,
      contactNumber: ContactNumber(
        countryCode: countryCode,
        isPrimary: isPrimary,
        isWhatsApp: isWhatsApp,
        number: number,
      ),
      agent: agent,
      cro: cro,
      referredBy: referredBy,
    );

    return await _clientRepository.createClient(request: request);
  }

  @override
  Future<DataResponse> createClientForUser({
    required String userId,
    required String accountType,
    required String? businessName,
  }) async {
    ConvertToClientRequest request = ConvertToClientRequest(
      userId: userId,
      accountType: accountType,
      businessName: businessName,
    );

    return await _clientRepository.createClientForUser(request);
  }

  @override
  Future<DataResponse> deactivateClient(String id) async {
    return await _clientRepository.deactivateClient(id);
  }

  @override
  Future<DataResponse<Client>> getClientDetailsById(String id) async {
    return await _clientRepository.getClientDetailsById(id);
  }

  @override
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
  }) async {
    return await _clientRepository.getClients(
      countries: countries,
      createdBy: createdBy,
      districts: districts,
      isActive: isActive,
      referredBy: referredBy,
      cro: cro,
      agents: agents,
      sortBy: sortBy,
      sortOrder: sortOrder,
      states: states,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
  Future<DataResponse> updateClient({
    required String id,
    String? agent,
    String? cro,
  }) async {
    UpdateClientRequest request = UpdateClientRequest(
      agent: agent,
      cro: cro,
    );

    return await _clientRepository.updateClient(id: id, request: request);
  }

  @override
  Future<DataResponse<Accounts>> getAccountsOfClient(String id) async {
    return await _clientRepository.getAccountsOfClient(id);
  }
}
