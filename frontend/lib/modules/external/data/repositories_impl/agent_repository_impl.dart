import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/external/data/data_source/agent_api_service.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/modules/external/data/model/request/upsert_agent_request.dart';
import 'package:taxzilla_app/modules/external/domain/repositories/agent_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class AgentRepositoryImpl implements AgentsRepository {
  final AgentApiService _agentApiService;

  AgentRepositoryImpl(this._agentApiService);

  @override
  Future<DataResponse> activateAgent(String id) async {
    try {
      final result = await _agentApiService.activateAgent(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createAgent(UpsertAgentRequest request) async {
    try {
      final result = await _agentApiService.createAgent(request);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createAgentForUser(ConvertToUserRequest request) async {
    try {
      final result = await _agentApiService.createAgentForUser(request);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateAgent(String id) async {
    try {
      final result = await _agentApiService.deactivateAgent(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<UserData>> getAgentDetailsById(String id) async {
    try {
      final result = await _agentApiService.getAgentById(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<UsersData>> getAgents({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? createdBy,
    List<String>? referredBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  }) async {
    try {
      final result = await _agentApiService.getAgents(
        countries: countries.isNullOrEmpty() ? null : countries!.join(','),
        createdBy: createdBy.isNullOrEmpty() ? null : createdBy!.join(','),
        districts: districts.isNullOrEmpty() ? null : districts!.join(','),
        referredBy: referredBy.isNullOrEmpty() ? null : referredBy!.join(','),
        states: states.isNullOrEmpty() ? null : states!.join(','),
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        name: name,
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateAgent(
      {required String id, required UpsertAgentRequest request}) async {
    try {
      final result = await _agentApiService.updateAgent(id, request);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<UserData>> transferAgent({required String id}) async {
    try {
      final result = await _agentApiService.transferAgent(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
