import 'package:taxzilla_app/modules/home/data/model/request/update_user_contact_info.dart';
import 'package:taxzilla_app/modules/home/data/model/request/update_user_request.dart';
import 'package:taxzilla_app/modules/home/data/model/response/create_user_response.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/create_user_request.dart';
import 'package:taxzilla_app/shared/data/models/request/update_profile_picture_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';

abstract class UsersRepository {
  Future<DataResponse<List<User>>> getAllUsers({
    bool? isActive,
    String? search,
    int? limit,
  });

  Future<DataResponse<User>> getUserDetailsById({required String id});

  Future<DataResponse> updateUser(
      {required String id, required UpdateUserRequest request});

  Future<DataResponse> updateUserContactInfo(
      {required String id, required UpdateUserContactInfo request});

  Future<DataResponse<CreateUserResponse>> createUser(
      {required CreateUserRequest request});

  Future<DataResponse> updateProfilePicture(
      {required UpdateProfilePictureRequest request});

  Future<DataResponse> updateVerificationStatus({required String id});

  Future<DataResponse> resetPassword(
      {required String id, required String password});
}
