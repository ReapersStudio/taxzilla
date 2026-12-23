import 'package:taxzilla_app/modules/options/data/model/request/upsert_district_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DistrictsRepository {
  Future<DataResponse<List<District>>> getDistricts({
    List<String>? states,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<District>> getDistrictById({required String id});

  Future<DataResponse<District>> deactivateDistrict({required String id});

  Future<DataResponse<District>> activateDistrict({required String id});

  Future<DataResponse<District>> createDistrict(
    UpsertDistrictRequest request,
  );

  Future<DataResponse<District>> updateDistrict({
    required String id,
    required UpsertDistrictRequest request,
  });
}
