import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class ProfileRepository {
  Future<DataResponse<SignOutResult>> signOut();

  Future<DataResponse<Uri>> setUpTotp();

  Future<DataResponse<UserMfaPreference>> getCurrentMFA();

  Future<DataResponse> verifyTotp(String code);
}
