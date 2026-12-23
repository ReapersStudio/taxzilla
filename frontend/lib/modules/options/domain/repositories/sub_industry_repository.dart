import 'package:taxzilla_app/modules/options/data/model/request/upsert_sub_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class SubIndustryRepository {
  Future<DataResponse<List<SubIndustry>>> getSubIndustries({
    List<String>? industries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<SubIndustry>> getSubIndustryDetailsById(String id);

  Future<DataResponse> deactivateSubIndustry(String id);

  Future<DataResponse> activateSubIndustry(String id);

  Future<DataResponse> createSubIndustry(UpsertSubIndustryRequest request);

  Future<DataResponse> updateSubIndustry(
      {required String id, required UpsertSubIndustryRequest request});
}
