import 'package:taxzilla_app/modules/services/data/model/request/upsert_vertical_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/vertical_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/vertical/vertical_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class VerticalUseCaseImpl implements VerticalUsecase {
  final VerticalRepository _verticalRepository;

  VerticalUseCaseImpl(this._verticalRepository);

  @override
  Future<DataResponse<List<Vertical>>> getVerticals(
      {bool? isActive, String? sortOrder, String? sortBy}) async {
    return await _verticalRepository.getVerticals(
        isActive: isActive, sortOrder: sortOrder, sortBy: sortBy);
  }

  @override
  Future<DataResponse<Vertical>> createVertical({required String name}) async {
    UpsertVerticalRequest request = UpsertVerticalRequest(name: name);

    return await _verticalRepository.createVertical(request);
  }

  @override
  Future<DataResponse<Vertical>> deactivateVertical(String id) async {
    return await _verticalRepository.deactivateVertical(id);
  }

  @override
  Future<DataResponse<Vertical>> activateVertical(String id) async {
    return await _verticalRepository.activateVertical(id);
  }

  @override
  Future<DataResponse<Vertical>> getVerticalDetailsById(String id) async {
    return await _verticalRepository.getVerticalDetailsById(id);
  }

  @override
  Future<DataResponse<Vertical>> updateVertical(
      {required String id, required String name}) async {
    UpsertVerticalRequest request = UpsertVerticalRequest(name: name);

    return await _verticalRepository.updateVertical(id: id, request: request);
  }
}
