import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/sign_in_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/sign_in/sign_in_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class SignInUsecaseImpl implements SignInUsecase {
  final SignInRepository _signInRepository;

  SignInUsecaseImpl(this._signInRepository);

  @override
  Future<DataResponse<SignInResult>> signIn(
      {required String email, required String password}) async {
    return await _signInRepository.signIn(email, password);
  }

  @override
  Future<DataResponse<SignInResult>> loginWithOtp(
      {required String userName}) async {
    return await _signInRepository.loginWithOtp(userName);
  }

  @override
  Future<DataResponse<SignUpResult>> signUp(
      {required String email, required String password}) async {
    return await _signInRepository.signUp(email, password);
  }

  @override
  Future<DataResponse<SignInResult>> confirmMfaCode({
    required String confirmationCode,
  }) async {
    return await _signInRepository.confirmMfaCode(confirmationCode);
  }

  @override
  Future<DataResponse<SignInResult>> resendMfaCode(MfaType mfaType) async {
    return await _signInRepository.resendMfaCode(mfaType);
  }

  @override
  Future<DataResponse<SignInResult>> confirmTOTPUser(String code) async {
    return await _signInRepository.confirmTOTPUser(code);
  }

  @override
  Future<DataResponse> verifyTOTPCode({required String totpCode}) async {
    return await _signInRepository.verifyTOTPCode(totpCode);
  }

  @override
  Future<DataResponse<TotpSetupDetails>> mfaQrCodeGenerate() async {
    return await _signInRepository.mfaQrCodeGenerate();
  }

  @override
  Future<DataResponse<SignInResult>> confirmNewPassword(
      String newPassword) async {
    return await _signInRepository.confirmNewPassword(newPassword);
  }
}
