import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_contact_info.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_request.dart';
import 'package:taxzilla_app/modules/home/domain/repositories/users_repository.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/update_profile_picture_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

class UsersUsecaseImpl implements UsersUsecase {
  final UsersRepository _usersRepository;

  UsersUsecaseImpl(this._usersRepository);

  @override
  Future<DataResponse<List<User>>> getAllUsers({
    bool? isActive,
    String? search,
    int? limit,
  }) async {
    try {
      return await _usersRepository.getAllUsers(
        isActive: isActive,
        limit: limit,
        search: search,
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<User>> getUserDetailsById({required String id}) async {
    try {
      return await _usersRepository.getUserDetailsById(id: id);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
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
  }) async {
    UpdateUserRequest request = UpdateUserRequest(
      // name: name,
      address: Address(
        country: country,
        district: district,
        doorNo: doorNo,
        floor: floor,
        landMark: landMark,
        line1: line1,
        line2: line2,
        pincode: pincode,
        state: state,
      ),
    );

    return await _usersRepository.updateUser(id: id, request: request);
  }

  @override
  Future<DataResponse> updateUserBasicDetails({
    required String id,
    required String gender,
    required String first,
    String? middle,
    String? last,
    DateTime? dob,
  }) async {
    UpdateUserRequest request = UpdateUserRequest(
      gender: gender,
      name: Name(
        first: first,
        last: last,
        middle: middle,
      ),
      dob: dob,
    );

    return await _usersRepository.updateUser(id: id, request: request);
  }

  @override
  Future<DataResponse> updateReferredBy({
    required String id,
    required String referredBy,
  }) async {
    UpdateUserRequest request = UpdateUserRequest(
      referredBy: referredBy,
    );

    return await _usersRepository.updateUser(id: id, request: request);
  }

  @override
  Future<DataResponse> updateUserContactInfo({
    required String id,
    String? email,
    int? countryCode,
    int? number,
    bool? isPrimary,
    bool? isWhatsApp,
  }) async {
    UpdateUserContactInfo request = UpdateUserContactInfo(
      email: email,
      contactNumber: number != null
          ? ContactNumber(
              countryCode: countryCode,
              isPrimary: isPrimary,
              isWhatsApp: isWhatsApp,
              number: number,
            )
          : null,
    );

    return await _usersRepository.updateUserContactInfo(
        id: id, request: request);
  }

  @override
  Future<DataResponse> updateProfilePicture({
    required String id,
    required Uint8List file,
    required String fileName,
    required CustomFileType fileType,
  }) async {
    UpdateProfilePictureRequest request = UpdateProfilePictureRequest(
      id: id,
      file: file,
      fileName: fileName,
      fileType: fileType,
    );

    return await _usersRepository.updateProfilePicture(request: request);
  }

  @override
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
  }) async {
    UpdateUserRequest request = UpdateUserRequest(
      address: Address(
        country: country,
        district: district,
        doorNo: doorNo,
        floor: floor,
        landMark: landMark,
        line1: line1,
        line2: line2,
        pincode: pincode,
        state: state,
      ),
      gender: gender,
      dob: dob,
      name: Name(
        first: first,
        last: last,
        middle: middle,
      ),
    );

    return await _usersRepository.updateUser(id: id, request: request);
  }

  @override
  Future<DataResponse> updateVerificationStatus({required String id}) async {
    return await _usersRepository.updateVerificationStatus(id: id);
  }

  @override
  Future<DataResponse> resetPassword(
      {required String id, required String password}) async {
    return await _usersRepository.resetPassword(id: id, password: password);
  }
}
