import 'package:taxzilla_app/modules/organizations/data/model/request/create_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/update_vendor_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class VendorsRepository {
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
  });

  Future<DataResponse<UserData>> getVendorDetailsById(String id);

  Future<DataResponse> deactivateVendor(String id);

  Future<DataResponse> activateVendor(String id);

  Future<DataResponse<UserData>> createVendor(CreateVendorRequest request);

  Future<DataResponse> createVendorForUser(ConvertToUserRequest request);

  Future<DataResponse<UserData>> updateVendor(
      {required String id, required UpdateVendorRequest request});
}
