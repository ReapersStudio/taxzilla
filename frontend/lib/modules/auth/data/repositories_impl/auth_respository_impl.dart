import 'dart:developer';

import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/auth_api_service.dart';
import 'package:taxzilla_app/modules/auth/data/model/register_request.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/auth_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

/// A repository implementation that provides authentication functionalities using
/// AWS Cognito, including user session management, user attributes, and verification.
class AuthRepositoryImpl implements AuthRepository {
  final AuthApiService? _authApiService;

  AuthRepositoryImpl([this._authApiService]);

  /// Fetches the user ID of the current authenticated user.
  ///
  /// Returns:
  /// - `DataResponse.success` with the user ID if the session is valid.
  /// - `DataResponse.failure` with an error message if an `AuthException` occurs.
  @override
  Future<DataResponse<String>> getUserId() async {
    try {
      final CognitoAuthSession result =
          await Amplify.Auth.fetchAuthSession() as CognitoAuthSession;

      return DataResponse.success(
          data: result.userPoolTokensResult.value.username);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Retrieves the access token for the current authenticated user session.
  ///
  /// Logs the token when in debug mode.
  ///
  /// Returns:
  /// - `DataResponse.success` with the access token string.
  /// - `DataResponse.failure` if an error occurs during token retrieval.
  @override
  Future<DataResponse<String>> getToken({bool? refresh}) async {
    try {
      final CognitoAuthSession result = await Amplify.Auth.fetchAuthSession(
              options: refresh == null
                  ? null
                  : const FetchAuthSessionOptions(forceRefresh: true))
          as CognitoAuthSession;

      if (kDebugMode) {
        log('Tag: Token: ${result.userPoolTokensResult.value.accessToken.raw}');
      }

      return DataResponse.success(
          data: result.userPoolTokensResult.value.accessToken.raw);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Fetches the complete authentication session for the current user.
  ///
  /// Returns:
  /// - `DataResponse.success` with the current `AuthSession`.
  /// - `DataResponse.failure` if an `AuthException` is encountered.
  @override
  Future<DataResponse<AuthSession>> getAuthSession() async {
    try {
      final AuthSession result = await Amplify.Auth.fetchAuthSession();
      return DataResponse.success(data: result);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Retrieves the current user's attributes.
  ///
  /// Converts the attribute list into a `CognitoUser` entity.
  ///
  /// Returns:
  /// - `DataResponse.success` with the `CognitoUser` data if successful.
  /// - `DataResponse.failure` if an `AuthException` or `DioException` occurs.
  @override
  Future<DataResponse<CognitoUser>> getCognitoUser() async {
    try {
      final List<AuthUserAttribute> attributes =
          await Amplify.Auth.fetchUserAttributes();

      return DataResponse.success(
        data: CognitoUser.fromUserAttributes(attributes),
        message: 'Got User details successfully',
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  @override
  Future<DataResponse<AuthUser>> getCurrentUser() async {
    try {
      final AuthUser user = await Amplify.Auth.getCurrentUser();

      return DataResponse.success(
        data: user,
        message: 'Got User successfully',
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Fetches the current device associated with the user session.
  ///
  /// Returns:
  /// - `DataResponse.success` with the `AuthDevice` if successful.
  /// - `DataResponse.failure` if an error occurs.
  @override
  Future<DataResponse<AuthDevice>> getCurrentUserDevice() async {
    try {
      final device = await Amplify.Auth.fetchCurrentDevice();

      return DataResponse.success(
          data: device, message: 'Current Device Fetched Successfully..!');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Sends a verification code to the user for a specified attribute.
  ///
  /// Parameters:
  /// - `userAttributeKey`: The attribute for which to send a verification code.
  ///
  /// Returns:
  /// - `DataResponse.success` with the result of the verification code request.
  /// - `DataResponse.failure` if an error occurs.
  @override
  Future<DataResponse<SendUserAttributeVerificationCodeResult>>
      sendVerificationCode(AuthUserAttributeKey userAttributeKey) async {
    try {
      final SendUserAttributeVerificationCodeResult response =
          await Amplify.Auth.sendUserAttributeVerificationCode(
        userAttributeKey: userAttributeKey,
      );

      return DataResponse.success(
          data: response,
          message:
              'Verification Code Sent to ${response.codeDeliveryDetails.destination} successfully');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Confirms a user attribute by verifying the code sent to the user.
  ///
  /// Parameters:
  /// - `userAttributeKey`: The attribute to verify.
  /// - `code`: The verification code.
  ///
  /// Returns:
  /// - `DataResponse.success` if the attribute is verified successfully.
  /// - `DataResponse.failure` if verification fails.
  @override
  Future<DataResponse<ConfirmUserAttributeResult>> verifyUserAttribute(
      {required AuthUserAttributeKey userAttributeKey,
      required String code}) async {
    try {
      final ConfirmUserAttributeResult response =
          await Amplify.Auth.confirmUserAttribute(
              userAttributeKey: userAttributeKey, confirmationCode: code);

      return DataResponse.success(
          data: response,
          message: '${userAttributeKey.key} Verified successfully');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Updates the user's email and sends a confirmation code to verify it.
  ///
  /// Parameters:
  /// - `email`: The new email address.
  ///
  /// Returns:
  /// - `DataResponse.success` if the update is successful.
  /// - `DataResponse.failure` if an error occurs.
  @override
  Future<DataResponse<UpdateUserAttributeResult>> updateUserEmail(
      {required String email}) async {
    try {
      final UpdateUserAttributeResult response =
          await Amplify.Auth.updateUserAttribute(
        userAttributeKey: AuthUserAttributeKey.email,
        value: email,
      );
      final codeDeliveryDetails = response.nextStep.codeDeliveryDetails!;

      return DataResponse.success(
          data: response,
          message:
              'A confirmation code has been sent to ${codeDeliveryDetails.destination}. '
              'Please check your ${codeDeliveryDetails.deliveryMedium.name} for the code.');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Updates a specified user attribute.
  ///
  /// Parameters:
  /// - `userAttributeKey`: The attribute key to update.
  /// - `value`: The new value for the attribute.
  ///
  /// Returns:
  /// - `DataResponse.success` if the attribute is updated successfully.
  /// - `DataResponse.failure` if an error occurs.
  @override
  Future<DataResponse<UpdateUserAttributeResult>> updateUserAttribute(
      {required AuthUserAttributeKey userAttributeKey,
      required String value}) async {
    try {
      final UpdateUserAttributeResult response =
          await Amplify.Auth.updateUserAttribute(
        userAttributeKey: userAttributeKey,
        value: value,
      );

      return DataResponse.success(
          data: response,
          message: '${userAttributeKey.key} Updated successfully');
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }

  /// Signs the user out of the application.
  ///
  /// Returns:
  /// - `DataResponse.success` with the result of the sign-out process.
  /// - `DataResponse.failure` if an error occurs.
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
  Future<DataResponse> register({
    required String firstName,
    required String lastName,
    required String email,
    required String dob,
    required String countryCode,
    required String phoneNumber,
    required String userType,
    required String password,
  }) async {
    try {
      final request = RegisterRequest(
        name: Name(first: firstName, last: lastName),
        email: email,
        dob: dob,
        contactNumber:
            ContactNumber(countryCode: countryCode, number: phoneNumber),
        userType: userType,
        password: password,
      );
      final response = await _authApiService!.register(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
