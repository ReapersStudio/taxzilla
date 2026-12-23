import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class StatesUsecase {
  Future<DataResponse<List<State>>> getStates({
    List<String>? countries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<State>> getStateDetailsById(String id);

  Future<DataResponse<State>> deactivateState(String id);

  Future<DataResponse<State>> activateState(String id);

  Future<DataResponse<State>> createState({
    required String name,
    required String country,
  });

  Future<DataResponse<State>> updateState({
    required String id,
    required String name,
    required String country,
  });
}
