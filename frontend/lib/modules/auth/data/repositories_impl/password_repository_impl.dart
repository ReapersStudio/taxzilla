import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/auth_api_service.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/password_repositiry.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PasswordRepositoryImpl implements PasswordRepository {
  final AuthApiService _authApiService;

  PasswordRepositoryImpl(this._authApiService);

  @override
  Future<DataResponse<ResetPasswordResult>> resetPassword(
      String userName) async {
    try {
      final resolvedUsername = await _authApiService.resolveUsername(userName);
      final ResetPasswordResult response =
          await Amplify.Auth.resetPassword(username: resolvedUsername);

      return DataResponse.success(
          data: response, message: 'OTP Sent successfully');
    } on AmplifyException catch (e) {
      return DataResponse.failure(message: e.message);
    } catch (e) {
      return DataResponse.failure(
        message: 'Something went wrong. please try again!',
      );
    }
  }

  @override
  Future<DataResponse<ResetPasswordResult>> confirmResetPassword(
    String username,
    String newPassword,
    String confirmationCode,
  ) async {
    try {
      final resolvedUsername = await _authApiService.resolveUsername(username);
      final ResetPasswordResult response =
          await Amplify.Auth.confirmResetPassword(
              username: resolvedUsername,
              newPassword: newPassword,
              confirmationCode: confirmationCode);

      return DataResponse.success(data: response);
    } on AmplifyException catch (e) {
      return DataResponse.failure(message: e.message);
    } catch (e) {
      return DataResponse.failure(
        message: 'Something went wrong. please try again!',
      );
    }
  }

  @override
  Future<DataResponse<UpdatePasswordResult>> updatePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    try {
      UpdatePasswordResult response = await Amplify.Auth.updatePassword(
        oldPassword: oldPassword,
        newPassword: newPassword,
      );

      return DataResponse.success(data: response);
    } on AmplifyException catch (e) {
      return DataResponse.failure(message: e.message);
    } catch (e) {
      return DataResponse.failure(
        message: 'Something went wrong. please try again!',
      );
    }
  }
}
