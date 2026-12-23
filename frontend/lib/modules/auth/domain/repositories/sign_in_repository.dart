import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class SignInRepository {
  Future<DataResponse<SignInResult>> signIn(String username, String password);

  Future<DataResponse<SignInResult>> loginWithOtp(String phoneNumber);

  Future<DataResponse<SignUpResult>> signUp(String username, String password);

  Future<DataResponse<SignInResult>> confirmMfaCode(String confirmationCode);

  Future<DataResponse<SignInResult>> confirmNewPassword(String newPassword);

  Future<DataResponse<SignInResult>> resendMfaCode(MfaType mfaType);

  Future<DataResponse<SignInResult>> confirmTOTPUser(String otp);

  Future<DataResponse> verifyTOTPCode(String totpCode);

  Future<DataResponse<TotpSetupDetails>> mfaQrCodeGenerate();
}
