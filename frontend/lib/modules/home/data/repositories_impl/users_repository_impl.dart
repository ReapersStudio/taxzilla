import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/home/data/data_sources/remote/users_api_service.dart';
import 'package:taxzilla_app/modules/home/data/model/request/reset_password_request.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_contact_info.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_request.dart';
import 'package:taxzilla_app/modules/home/data/model/response/create_user_response.dart';
import 'package:taxzilla_app/modules/home/domain/repositories/users_repository.dart';
import 'package:taxzilla_app/shared/data/data_source/profile_picture_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/create_user_request.dart';
import 'package:taxzilla_app/shared/data/models/request/update_profile_picture_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

class UsersRepositoryImpl implements UsersRepository {
  final UsersApiService _usersApiService;
  final ProfilePictureService _profilePictureService;

  UsersRepositoryImpl(this._usersApiService, this._profilePictureService);

  @override
  Future<DataResponse<List<User>>> getAllUsers({
    bool? isActive,
    String? search,
    int? limit,
  }) async {
    try {
      final response = await _usersApiService.getUsers(
        isActive: isActive,
        search: search,
        limit: limit,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<User>> getUserDetailsById({required String id}) async {
    try {
      final response = await _usersApiService.getUserById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse> updateUser(
      {required String id, required UpdateUserRequest request}) async {
    try {
      final response = await _usersApiService.updateUser(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateUserContactInfo(
      {required String id, required UpdateUserContactInfo request}) async {
    try {
      final response =
          await _usersApiService.updateUserContactInfo(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateProfilePicture(
      {required UpdateProfilePictureRequest request}) async {
    try {
      return await _profilePictureService.updateProfilePicture(request);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateVerificationStatus({required String id}) async {
    try {
      final response = await _usersApiService.updateVerificationStatus(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> resetPassword(
      {required String id, required String password}) async {
    try {
      final response = await _usersApiService.resetPassword(
          id, ResetPasswordRequest(password: password));
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<CreateUserResponse>> createUser(
      {required CreateUserRequest request}) async {
    try {
      final response = await _usersApiService.createUser(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
