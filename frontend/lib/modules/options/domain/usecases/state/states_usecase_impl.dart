import 'package:taxzilla_app/modules/options/data/model/request/upsert_state_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/states_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/state/states_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class StatesUsecaseImpl implements StatesUsecase {
  final StatesRepository _statesRepository;

  StatesUsecaseImpl(this._statesRepository);

  @override
  Future<DataResponse<List<State>>> getStates({
    List<String>? countries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _statesRepository.getStates(
      countries: countries,
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
  Future<DataResponse<State>> createState({
    required String name,
    required String country,
  }) async {
    UpsertStateRequest request =
        UpsertStateRequest(name: name, country: country);

    return await _statesRepository.createState(request);
  }

  @override
  Future<DataResponse<State>> activateState(String id) async {
    return await _statesRepository.activateState(id);
  }

  @override
  Future<DataResponse<State>> deactivateState(String id) async {
    return await _statesRepository.deactivateState(id);
  }

  @override
  Future<DataResponse<State>> getStateDetailsById(String id) async {
    return await _statesRepository.getStateDetailsById(id);
  }

  @override
  Future<DataResponse<State>> updateState(
      {required String id,
      required String name,
      required String country}) async {
    UpsertStateRequest request =
        UpsertStateRequest(name: name, country: country);

    return await _statesRepository.updateState(id: id, request: request);
  }
}
