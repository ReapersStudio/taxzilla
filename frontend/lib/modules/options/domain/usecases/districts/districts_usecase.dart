import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DistrictsUsecase {
  Future<DataResponse<List<District>>> getDistricts({
    List<String>? states,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<District>> getDistrictById({required String id});

  Future<DataResponse<District>> deactivateDistrict({required String id});

  Future<DataResponse<District>> activateDistrict({required String id});

  Future<DataResponse<District>> createDistrict({
    required String name,
    required String state,
  });

  Future<DataResponse<District>> updateDistrict({
    required String id,
    required String name,
    required String state,
  });
}
