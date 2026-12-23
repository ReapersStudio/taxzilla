import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PasswordUsecase {
  Future<DataResponse<ResetPasswordResult>> resetPassword(
      {required String userName});

  Future<DataResponse<ResetPasswordResult>> confirmResetPassword(
      {required String username,
      required String newPassword,
      required String confirmationCode});

  Future<DataResponse<UpdatePasswordResult>> updatePassword(
      {required String oldPassword, required String newPassword});
}
