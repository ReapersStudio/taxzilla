import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/password_repositiry.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PasswordUsecaseImpl implements PasswordUsecase {
  final PasswordRepository _passwordRepository;

  PasswordUsecaseImpl(this._passwordRepository);

  @override
  Future<DataResponse<ResetPasswordResult>> resetPassword(
      {required String userName}) async {
    return _passwordRepository.resetPassword(userName);
  }

  @override
  Future<DataResponse<ResetPasswordResult>> confirmResetPassword(
      {required String username,
      required String newPassword,
      required String confirmationCode}) {
    return _passwordRepository.confirmResetPassword(
        username, newPassword, confirmationCode);
  }

  @override
  Future<DataResponse<UpdatePasswordResult>> updatePassword({
    required String oldPassword,
    required String newPassword,
  }) {
    return _passwordRepository.updatePassword(
        oldPassword: oldPassword, newPassword: newPassword);
  }
}
