import 'package:taxzilla_app/modules/options/data/model/request/upsert_district_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/districts_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/districts/districts_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DistrictsUsecaseImpl implements DistrictsUsecase {
  final DistrictsRepository _districtsRepository;
  DistrictsUsecaseImpl(this._districtsRepository);

  @override
  Future<DataResponse<List<District>>> getDistricts({
    List<String>? states,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _districtsRepository.getDistricts(
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
      states: states,
    );
  }

  @override
  Future<DataResponse<District>> getDistrictById({required String id}) async {
    return await _districtsRepository.getDistrictById(id: id);
  }

  @override
  Future<DataResponse<District>> deactivateDistrict(
      {required String id}) async {
    return await _districtsRepository.deactivateDistrict(id: id);
  }

  @override
  Future<DataResponse<District>> activateDistrict({required String id}) async {
    return await _districtsRepository.activateDistrict(id: id);
  }

  @override
  Future<DataResponse<District>> createDistrict({
    required String name,
    required String state,
  }) async {
    UpsertDistrictRequest request =
        UpsertDistrictRequest(name: name, state: state);

    return await _districtsRepository.createDistrict(request);
  }

  @override
  Future<DataResponse<District>> updateDistrict(
      {required String id, required String name, required String state}) async {
    UpsertDistrictRequest request =
        UpsertDistrictRequest(name: name, state: state);

    return await _districtsRepository.updateDistrict(id: id, request: request);
  }
}
