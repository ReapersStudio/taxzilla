import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/states_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_state_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/states_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class StatesRepositoryImpl implements StatesRepository {
  final StatesApiService _statesApiService;

  StatesRepositoryImpl(this._statesApiService);
  @override
  Future<DataResponse<List<State>>> getStates({
    List<String>? countries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _statesApiService.getStates(
        countries: countries.isNullOrEmpty() ? null : countries?.join(','),
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<State>> createState(UpsertStateRequest request) async {
    try {
      final response = await _statesApiService.createState(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<State>> activateState(String id) async {
    try {
      final response = await _statesApiService.activateState(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<State>> deactivateState(String id) async {
    try {
      final response = await _statesApiService.deactivateState(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<State>> getStateDetailsById(String id) async {
    try {
      final response = await _statesApiService.getStatesById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<State>> updateState(
      {required String id, required UpsertStateRequest request}) async {
    try {
      final response = await _statesApiService.updateState(
        id,
        request,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }
}
