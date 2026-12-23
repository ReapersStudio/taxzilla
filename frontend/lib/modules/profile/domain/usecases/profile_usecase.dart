import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class ProfileUsecase {
  Future<DataResponse<SignOutResult>> signOut();

  Future<DataResponse<UserMfaPreference>> getCurrentMFA();

  Future<DataResponse<Uri>> setUpTotp();

  Future<DataResponse> verifyTotp(String code);
}
