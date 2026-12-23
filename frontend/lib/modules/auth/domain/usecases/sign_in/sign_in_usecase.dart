import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class SignInUsecase {
  Future<DataResponse<SignInResult>> signIn({
    required String email,
    required String password,
  });

  Future<DataResponse<SignInResult>> loginWithOtp({required String userName});

  Future<DataResponse<SignUpResult>> signUp({
    required String email,
    required String password,
  });

  Future<DataResponse<SignInResult>> confirmMfaCode(
      {required String confirmationCode});

  Future<DataResponse<SignInResult>> resendMfaCode(MfaType mfaType);

  Future<DataResponse<SignInResult>> confirmTOTPUser(String code);

  Future<DataResponse<SignInResult>> confirmNewPassword(String newPassword);

  Future<DataResponse> verifyTOTPCode({required String totpCode});

  Future<DataResponse<TotpSetupDetails>> mfaQrCodeGenerate();
}
