import 'package:taxzilla_app/modules/options/data/model/request/upsert_vendor_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class VendortypesRepository {
  Future<DataResponse<VendorTypeData>> getVendorTypes({
    List<String>? createdBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  });

  Future<DataResponse<VendorType>> getVendorTypeDetailsById(String id);

  Future<DataResponse<VendorType>> deactivateVendorType(String id);

  Future<DataResponse<VendorType>> activateVendorType(String id);

  Future<DataResponse<VendorType>> createVendorType(
      UpsertVendorTypeRequest request);

  Future<DataResponse<VendorType>> updateVendorType(
      {required String id, required UpsertVendorTypeRequest request});
}
