import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/domain/repositories/profile_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<DataResponse<SignOutResult>> signOut() async {
    try {
      final SignOutResult result = await Amplify.Auth.signOut();

      if (result is CognitoCompleteSignOut) {
        return DataResponse.success(
          data: result,
          message: 'Sign-Out Successfull',
        );
      }

      return DataResponse.failure(
        data: result,
        message: result.toJson().toString(),
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<Uri>> setUpTotp() async {
    try {
      final TotpSetupDetails totpSetup = await Amplify.Auth.setUpTotp();

      final Uri result =
          totpSetup.getSetupUri(appName: TrConstants.taxzilla.tr);

      return DataResponse.success(
          data: result, message: 'Totp Fetched successfully');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse> verifyTotp(String code) async {
    try {
      return await Amplify.Auth.verifyTotpSetup(code).then(
          (_) => DataResponse.success(message: 'Totp Verified successfully'));
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<UserMfaPreference>> getCurrentMFA() async {
    try {
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);

      final UserMfaPreference result = await cognitoPlugin.fetchMfaPreference();

      return DataResponse.success(
          data: result,
          message: 'Multi factor authentication fetched successfully');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }
}
