import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/client/data/data_sources/remote/clients_api_service.dart';
import 'package:taxzilla_app/modules/client/data/model/request/convert_to_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/create_client_request.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_client_request.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/modules/client/domain/repository/client_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class ClientRepositoryImpl implements ClientRepository {
  final ClientsApiService _clientsApiService;

  ClientRepositoryImpl(this._clientsApiService);

  @override
  Future<DataResponse<Client>> activateClient(String id) async {
    try {
      final response = await _clientsApiService.activateClient(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createClient(
      {required CreateClientRequest request}) async {
    try {
      final response = await _clientsApiService.createClient(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createClientForUser(
      ConvertToClientRequest request) async {
    try {
      final result = await _clientsApiService.createClientForUser(request);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Client>> deactivateClient(String id) async {
    try {
      final response = await _clientsApiService.deactivateClient(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Client>> getClientDetailsById(String id) async {
    try {
      final response = await _clientsApiService.getClientById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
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
    try {
      final response = await _clientsApiService.getClients(
        countries: countries.isNullOrEmpty() ? null : countries!.join(','),
        createdBy: createdBy.isNullOrEmpty() ? null : createdBy!.join(','),
        districts: districts.isNullOrEmpty() ? null : districts!.join(','),
        referredBy: referredBy.isNullOrEmpty() ? null : referredBy!.join(','),
        cro: cro.isNullOrEmpty() ? null : cro!.join(','),
        agents: agents.isNullOrEmpty() ? null : agents!.join(','),
        states: states.isNullOrEmpty() ? null : states!.join(','),
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        name: name,
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Client>> updateClient(
      {required String id, required UpdateClientRequest request}) async {
    try {
      final response = await _clientsApiService.updateClient(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Accounts>> getAccountsOfClient(String id) async {
    try {
      final response = await _clientsApiService.getAccountsOfClient(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
