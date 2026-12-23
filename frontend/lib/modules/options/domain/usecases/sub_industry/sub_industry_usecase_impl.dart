import 'package:taxzilla_app/modules/options/data/model/request/upsert_sub_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/sub_industry_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/sub_industry/sub_industry_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class SubIndustryUseCaseImpl implements SubIndustryUsecase {
  final SubIndustryRepository _subIndustryRepository;

  SubIndustryUseCaseImpl(this._subIndustryRepository);

  @override
  Future<DataResponse<List<SubIndustry>>> getSubIndustries({
    List<String>? industries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _subIndustryRepository.getSubIndustries(
      industries: industries,
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
  Future<DataResponse> createSubIndustry({
    required String name,
    required String industry,
  }) async {
    UpsertSubIndustryRequest request =
        UpsertSubIndustryRequest(name: name, industry: industry);

    return await _subIndustryRepository.createSubIndustry(request);
  }

  @override
  Future<DataResponse> deactivateSubIndustry(String id) async {
    return await _subIndustryRepository.deactivateSubIndustry(id);
  }

  @override
  Future<DataResponse> activateSubIndustry(String id) async {
    return await _subIndustryRepository.activateSubIndustry(id);
  }

  @override
  Future<DataResponse<SubIndustry>> getSubIndustryDetailsById(String id) async {
    return await _subIndustryRepository.getSubIndustryDetailsById(id);
  }

  @override
  Future<DataResponse> updateSubIndustry({
    required String id,
    required String name,
    required String industry,
  }) async {
    UpsertSubIndustryRequest request =
        UpsertSubIndustryRequest(name: name, industry: industry);

    return await _subIndustryRepository.updateSubIndustry(
        id: id, request: request);
  }
}
