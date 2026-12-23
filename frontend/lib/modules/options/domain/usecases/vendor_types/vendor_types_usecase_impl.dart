import 'package:taxzilla_app/modules/options/data/model/request/upsert_vendor_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/vendor_types_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class VendorTypesUsecaseImpl implements VendorTypesUsecase {
  final VendortypesRepository _vendorTypesRespository;

  VendorTypesUsecaseImpl(this._vendorTypesRespository);

  @override
  Future<DataResponse<VendorType>> createVendorType(
      {required String name}) async {
    UpsertVendorTypeRequest request = UpsertVendorTypeRequest(name: name);
    return await _vendorTypesRespository.createVendorType(request);
  }

  @override
  Future<DataResponse<VendorType>> deactivateVendorType(String id) async {
    return await _vendorTypesRespository.deactivateVendorType(id);
  }

  @override
  Future<DataResponse<VendorType>> activateVendorType(String id) async {
    return await _vendorTypesRespository.activateVendorType(id);
  }

  @override
  Future<DataResponse<VendorType>> getVendorTypeDetailsById(String id) async {
    return await _vendorTypesRespository.getVendorTypeDetailsById(id);
  }

  @override
  Future<DataResponse<VendorTypeData>> getVendorTypes({
    List<String>? createdBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  }) async {
    return await _vendorTypesRespository.getVendorTypes(
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
      createdBy: createdBy,
      limit: limit,
      name: name,
      page: page,
    );
  }

  @override
  Future<DataResponse<VendorType>> updateVendorType(
      {required String id, required String name}) async {
    UpsertVendorTypeRequest request = UpsertVendorTypeRequest(name: name);

    return await _vendorTypesRespository.updateVendorType(
        id: id, request: request);
  }
}
