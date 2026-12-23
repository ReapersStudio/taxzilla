import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class AuthRepository {
  Future<DataResponse<String>> getUserId();

  Future<DataResponse<String>> getToken({bool? refresh});

  Future<DataResponse<AuthSession>> getAuthSession();

  Future<DataResponse<CognitoUser>> getCognitoUser();

  Future<DataResponse<AuthUser>> getCurrentUser();

  Future<DataResponse<AuthDevice>> getCurrentUserDevice();

  Future<DataResponse<SignOutResult>> signOut();

  Future<DataResponse<SendUserAttributeVerificationCodeResult>>
      sendVerificationCode(AuthUserAttributeKey userAttributeKey);

  Future<DataResponse<ConfirmUserAttributeResult>> verifyUserAttribute(
      {required AuthUserAttributeKey userAttributeKey, required String code});

  Future<DataResponse<UpdateUserAttributeResult>> updateUserAttribute(
      {required AuthUserAttributeKey userAttributeKey, required String value});

  Future<DataResponse<UpdateUserAttributeResult>> updateUserEmail(
      {required String email});

  Future<DataResponse> register(
      {required String firstName,
      required String lastName,
      required String email,
      required String dob,
      required String countryCode,
      required String phoneNumber,
      required String userType,
      required String password});
}
