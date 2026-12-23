import 'package:taxzilla_app/modules/options/data/model/request/upsert_state_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class StatesRepository {
  Future<DataResponse<List<State>>> getStates({
    List<String>? countries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<State>> getStateDetailsById(String id);

  Future<DataResponse<State>> activateState(String id);

  Future<DataResponse<State>> deactivateState(String id);

  Future<DataResponse<State>> createState(
    UpsertStateRequest request,
  );

  Future<DataResponse<State>> updateState({
    required String id,
    required UpsertStateRequest request,
  });
}
