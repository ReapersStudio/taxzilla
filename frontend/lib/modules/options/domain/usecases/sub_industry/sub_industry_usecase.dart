import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class SubIndustryUsecase {
  Future<DataResponse<List<SubIndustry>>> getSubIndustries({
    List<String>? industries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<SubIndustry>> getSubIndustryDetailsById(String id);

  Future<DataResponse> deactivateSubIndustry(String id);

  Future<DataResponse> activateSubIndustry(String id);

  Future<DataResponse> createSubIndustry(
      {required String name, required String industry});

  Future<DataResponse> updateSubIndustry(
      {required String id, required String name, required String industry});
}
