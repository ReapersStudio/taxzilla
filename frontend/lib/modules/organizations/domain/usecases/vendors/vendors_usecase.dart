import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

abstract class VendorsUsecase {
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

  Future<DataResponse<UserData>> getVendorsDetailsById(
    String id,
  );

  Future<DataResponse> deactivateVendor(String id);

  Future<DataResponse> activateVendor(String id);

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
  });

  Future<DataResponse> createVendorForUser(String id);

  Future<DataResponse<UserData>> updateVendor({
    required String id,
    required List<VendorType> vendorTypes,
  });
}
