import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/auth_api_service.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/sign_in_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class SignInRepositoryImpl implements SignInRepository {
  final AuthApiService _authApiService;

  SignInRepositoryImpl(this._authApiService);

  @override
  Future<DataResponse<SignInResult>> signIn(
      String username, String password) async {
    try {
      final resolvedUsername = await _authApiService.resolveUsername(username);
      final SignInResult response = await Amplify.Auth.signIn(
        username: resolvedUsername,
        password: password,
        options: const SignInOptions(
          pluginOptions: CognitoSignInPluginOptions(
            authFlowType: AuthenticationFlowType.userSrpAuth,
          ),
        ),
      );

      return DataResponse.success(
        data: response,
        message: 'Login Successfull',
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on NotAuthorizedServiceException catch (e) {
      return DataResponse.failure(message: e.message);
    } on InvalidStateException catch (e) {
      return DataResponse.failure(message: e.message);
    } on UserNotConfirmedException catch (e) {
      return DataResponse.failure(message: e.message);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignInResult>> loginWithOtp(String userName) async {
    try {
      final resolvedUsername = await _authApiService.resolveUsername(userName);
      final SignInResult response = await Amplify.Auth.signIn(
        username: resolvedUsername,
        options: const SignInOptions(
          pluginOptions: CognitoSignInPluginOptions(
            authFlowType: AuthenticationFlowType.customAuthWithoutSrp,
          ),
        ),
      );

      return DataResponse.success(
        data: response,
        message: 'Otp Sent successfully',
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on NotAuthorizedServiceException catch (e) {
      return DataResponse.failure(message: e.message);
    } on InvalidStateException catch (e) {
      return DataResponse.failure(message: e.message);
    } on UserNotConfirmedException catch (e) {
      return DataResponse.failure(message: e.message);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignUpResult>> signUp(
      String username, String password) async {
    try {
      final SignUpResult response = await Amplify.Auth.signUp(
        username: username,
        password: password,
      );

      return DataResponse.success(
        data: response,
        message: 'SignUp Successfull',
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on NotAuthorizedServiceException catch (e) {
      return DataResponse.failure(message: e.message);
    } on InvalidStateException catch (e) {
      return DataResponse.failure(message: e.message);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignInResult>> confirmMfaCode(
      String confirmationCode) async {
    try {
      final SignInResult result =
          await Amplify.Auth.confirmSignIn(confirmationValue: confirmationCode);
      return DataResponse.success(
        data: result,
        message: 'Sucssfully verified.',
      );
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignInResult>> resendMfaCode(MfaType mfaType) async {
    try {
      final SignInResult result = await Amplify.Auth.confirmSignIn(
          confirmationValue: mfaType.confirmationValue);

      return DataResponse.success(
        data: result,
        message: 'Code resent successfully',
      );
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignInResult>> confirmTOTPUser(String totp) async {
    try {
      final SignInResult result =
          await Amplify.Auth.confirmSignIn(confirmationValue: totp);

      return DataResponse.success(
        data: result,
        message: 'Code Verified Successfully',
      );
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse> verifyTOTPCode(String totpCode) async {
    try {
      await Amplify.Auth.verifyTotpSetup(totpCode);

      return DataResponse.success(message: 'Totp verified Successfully!');
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<TotpSetupDetails>> mfaQrCodeGenerate() async {
    try {
      final TotpSetupDetails response = await Amplify.Auth.setUpTotp();

      return DataResponse.success(
        data: response,
        message: 'Qr Code was successfully generated!.',
      );
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<SignInResult>> confirmNewPassword(
      String newPassword) async {
    try {
      final SignInResult result = await Amplify.Auth.confirmSignIn(
        confirmationValue: newPassword,
        options: const ConfirmSignInOptions(
          pluginOptions: CognitoConfirmSignInPluginOptions(
            userAttributes: {
              /// Pass Missed User Attributes
              ///
            },
          ),
        ),
      );

      return DataResponse.success(
          data: result, message: 'Password was successfully changed.');
    } on AuthException catch (e) {
      safePrint('Error confirming new password: ${e.toJson()}');
      return DataResponse.failure(message: e.message);
    }
  }
}
