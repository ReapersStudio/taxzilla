import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/configs/data/data_source/configs_api_service.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/task_status_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_roles_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_prefixes_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_quote_request.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';
import 'package:taxzilla_app/modules/configs/domain/repositories/configs_repository.dart';

class ConfigsRepositoryImpl implements ConfigsRepository {
  final ConfigsApiService _configsApiService;

  ConfigsRepositoryImpl(this._configsApiService);

  @override
  Future<DataResponse<Configs>> getConfigs() async {
    try {
      final response = await _configsApiService.getConfigs();
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> updatePrefixes(
      UpdatePrefixesRequest request) async {
    try {
      final response = await _configsApiService.updatePrefixes(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> updateRoles(UpdateRolesRequest request) async {
    try {
      final response = await _configsApiService.updateRoles(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> updateQuote(UpdateQuoteRequest request) async {
    try {
      final response = await _configsApiService.updateQuoteOfTheDay(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> activateTaskStatus(String id) async {
    try {
      final response = await _configsApiService.activateTaskStatus(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> createTaskStatus(
      CreateTaskStatusRequest request) async {
    try {
      final response = await _configsApiService.createTaskStatus(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> deleteTaskStatus(String id) async {
    try {
      final response = await _configsApiService.deleteTaskStatus(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Configs>> updateTaskStatus(
      UpdateTaskStatusRequest request) async {
    try {
      final response =
          await _configsApiService.updateTaskStatus(request.id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
