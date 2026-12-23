import 'package:taxzilla_app/modules/options/data/model/request/upsert_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/industry_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class IndustryUseCaseImpl implements IndustryUsecase {
  final IndustryRepository _industryRepository;

  IndustryUseCaseImpl(this._industryRepository);

  @override
  Future<DataResponse<List<Industry>>> getIndustries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _industryRepository.getIndustries(
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
  Future<DataResponse<Industry>> createIndustry({required String name}) async {
    UpsertIndustryRequest request = UpsertIndustryRequest(name: name);

    return await _industryRepository.createIndustry(request);
  }

  @override
  Future<DataResponse<Industry>> deactivateIndustry(String id) async {
    return await _industryRepository.deactivateIndustry(id);
  }

  @override
  Future<DataResponse<Industry>> activateIndustry(String id) async {
    return await _industryRepository.activateIndustry(id);
  }

  @override
  Future<DataResponse<Industry>> getIndustryDetailsById(String id) async {
    return await _industryRepository.getIndustryDetailsById(id);
  }

  @override
  Future<DataResponse<Industry>> updateIndustry(
      {required String id, required String name}) async {
    UpsertIndustryRequest request = UpsertIndustryRequest(name: name);

    return await _industryRepository.updateIndustry(id: id, request: request);
  }
}
