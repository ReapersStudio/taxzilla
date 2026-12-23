import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/auth_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class AuthUsecaseImpl implements AuthUsecase {
  final AuthRepository _authRepository;

  AuthUsecaseImpl(this._authRepository);

  @override
  Future<DataResponse<String>> getUserId() async {
    return await _authRepository.getUserId();
  }

  @override
  Future<DataResponse<String>> getToken({bool? refresh}) async {
    return await _authRepository.getToken(refresh: refresh);
  }

  @override
  Future<DataResponse<AuthSession>> getAuthSession() async {
    return await _authRepository.getAuthSession();
  }

  @override
  Future<DataResponse<CognitoUser>> getCognitoUser() async {
    return await _authRepository.getCognitoUser();
  }

  @override
  Future<DataResponse<AuthUser>> getCurrentUser() async {
    return await _authRepository.getCurrentUser();
  }

  @override
  Future<DataResponse<AuthDevice>> getCurrentUserDevice() async {
    return await _authRepository.getCurrentUserDevice();
  }

  @override
  Future<DataResponse<SignOutResult>> signOut() async {
    return await _authRepository.signOut();
  }

  @override
  Future<DataResponse<SendUserAttributeVerificationCodeResult>>
      sendVerificationCode() async {
    return await _authRepository
        .sendVerificationCode(AuthUserAttributeKey.email);
  }

  @override
  Future<DataResponse<ConfirmUserAttributeResult>> verifyEmail(
      String code) async {
    return await _authRepository.verifyUserAttribute(
        userAttributeKey: AuthUserAttributeKey.email, code: code);
  }

  @override
  Future<DataResponse<UpdateUserAttributeResult>> updateUserAttribute(
      {required AuthUserAttributeKey userAttributeKey,
      required String value}) async {
    return await _authRepository.updateUserAttribute(
        userAttributeKey: userAttributeKey, value: value);
  }

  @override
  Future<DataResponse<UpdateUserAttributeResult>> updateUserEmail(
      {required String email}) async {
    return await _authRepository.updateUserEmail(email: email);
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
    return await _authRepository.register(
      firstName: firstName,
      lastName: lastName,
      email: email,
      dob: dob,
      countryCode: countryCode,
      phoneNumber: phoneNumber,
      userType: userType,
      password: password,
    );
  }
}
