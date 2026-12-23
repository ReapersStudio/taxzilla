import 'package:taxzilla_app/modules/options/data/model/request/upsert_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class IndustryRepository {
  Future<DataResponse<List<Industry>>> getIndustries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Industry>> getIndustryDetailsById(String id);

  Future<DataResponse<Industry>> deactivateIndustry(String id);

  Future<DataResponse<Industry>> activateIndustry(String id);

  Future<DataResponse<Industry>> createIndustry(UpsertIndustryRequest request);

  Future<DataResponse<Industry>> updateIndustry(
      {required String id, required UpsertIndustryRequest request});
}
