import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/client/data/model/request/update_account_picture_request.dart';
import 'package:taxzilla_app/shared/data/models/request/update_profile_picture_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

class ProfilePictureService {
  final Dio dio;

  ProfilePictureService(this.dio);

  Future<DataResponse> updateProfilePicture(
      UpdateProfilePictureRequest request) async {
    try {
      Response response = await dio.put(
        '/users/${request.id}/profilePicture',
        data: request.toFormData(),
      );

      final data = MessageResponse.fromJson(response.data);

      return DataResponse(
        status: response.statusCode == 200 || response.statusCode == 201
            ? Status.success
            : Status.failure,
        data: data,
        message: data.message,
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  Future<DataResponse> updateAccountPicture(
      UpdateAccountPictureRequest request) async {
    try {
      Response response = await dio.put(
        '/accounts/${request.id}/picture',
        data: request.toFormData(),
      );

      final MessageResponse data = MessageResponse.fromJson(response.data);

      return DataResponse(
        status: response.statusCode == 200 || response.statusCode == 201
            ? Status.success
            : Status.failure,
        data: data,
        message: data.message,
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
