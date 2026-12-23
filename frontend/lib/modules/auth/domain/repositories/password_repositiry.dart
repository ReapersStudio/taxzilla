import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PasswordRepository {
  Future<DataResponse<ResetPasswordResult>> resetPassword(String userName);

  Future<DataResponse<ResetPasswordResult>> confirmResetPassword(
      String username, String newPassword, String confirmationCode);

  Future<DataResponse<UpdatePasswordResult>> updatePassword(
      {required String oldPassword, required String newPassword});
}
