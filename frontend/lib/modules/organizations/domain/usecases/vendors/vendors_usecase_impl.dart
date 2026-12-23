import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/create_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/update_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/vendors_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class VendorsUsecaseImpl implements VendorsUsecase {
  final VendorsRepository _vendorsRespository;

  VendorsUsecaseImpl(this._vendorsRespository);

  @override
  Future<DataResponse<UserData>> createVendor({
    required String firstName,
    String? middleName,
    String? lastName,
    String? email,
    required int countryCode,
    required int number,
    bool? isPrimary,
    bool? isWhatsApp,
    required List<VendorType> vendorTypes,
  }) async {
    CreateVendorRequest request = CreateVendorRequest(
      name: Name(
        first: firstName,
        middle: middleName.isNullOrEmpty ? null : middleName,
        last: lastName.isNullOrEmpty ? null : lastName,
      ),
      email: email.isNullOrEmpty ? null : email,
      contactNumber: ContactNumber(
        countryCode: countryCode,
        number: number,
        isPrimary: isPrimary,
        isWhatsApp: isWhatsApp,
      ),
      vendorType: vendorTypes.map((type) => type.id).toList(),
    );

    return await _vendorsRespository.createVendor(request);
  }

  @override
  Future<DataResponse> deactivateVendor(String id) async {
    return await _vendorsRespository.deactivateVendor(id);
  }

  @override
  Future<DataResponse> activateVendor(String id) async {
    return await _vendorsRespository.activateVendor(id);
  }

  @override
  Future<DataResponse<UsersData>> getVendors({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? createdBy,
    List<String>? referredBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  }) async {
    return await _vendorsRespository.getVendors(
      countries: countries,
      createdBy: createdBy,
      districts: districts,
      isActive: isActive,
      referredBy: referredBy,
      sortBy: sortBy,
      sortOrder: sortOrder,
      states: states,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
  Future<DataResponse<UserData>> updateVendor({
    required String id,
    required List<VendorType> vendorTypes,
  }) async {
    UpdateVendorRequest request = UpdateVendorRequest(
      vendorTypes: vendorTypes.map((e) => e.id).toList(),
    );

    return await _vendorsRespository.updateVendor(id: id, request: request);
  }

  @override
  Future<DataResponse<UserData>> getVendorsDetailsById(String id) async {
    return await _vendorsRespository.getVendorDetailsById(id);
  }

  @override
  Future<DataResponse> createVendorForUser(String id) async {
    ConvertToUserRequest request = ConvertToUserRequest(userId: id);
    return await _vendorsRespository.createVendorForUser(request);
  }
}
