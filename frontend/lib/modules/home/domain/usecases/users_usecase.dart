import 'dart:typed_data';

import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

abstract class UsersUsecase {
  Future<DataResponse<List<User>>> getAllUsers({
    bool? isActive,
    String? search,
    int? limit,
  });

  Future<DataResponse<User>> getUserDetailsById({required String id});

  Future<DataResponse> updateUser({
    required String id,
    required String first,
    String? middle,
    String? last,
    required String gender,
    DateTime? dob,
    required String doorNo,
    String? floor,
    required String line1,
    String? line2,
    String? landMark,
    required String country,
    required String state,
    required String district,
    required int pincode,
  });

  Future<DataResponse> updateUserAddressInfo({
    required String id,
    required String line1,
    String? line2,
    required String doorNo,
    String? floor,
    String? landMark,
    required String district,
    required String state,
    required String country,
    required int pincode,
    //  Name? name,
  });

  Future<DataResponse> updateUserBasicDetails({
    required String id,
    required String gender,
    required String first,
    String? middle,
    String? last,
    DateTime? dob,
  });

  Future<DataResponse> updateReferredBy({
    required String id,
    required String referredBy,
  });

  Future<DataResponse> updateUserContactInfo({
    required String id,
    String? email,
    int? countryCode,
    int? number,
    bool? isPrimary,
    bool? isWhatsApp,
  });

  Future<DataResponse> updateProfilePicture({
    required String id,
    required Uint8List file,
    required String fileName,
    required CustomFileType fileType,
  });

  Future<DataResponse> updateVerificationStatus({required String id});

  Future<DataResponse> resetPassword({
    required String id,
    required String password,
  });
}
