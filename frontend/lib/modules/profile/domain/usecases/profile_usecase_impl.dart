import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:taxzilla_app/modules/profile/domain/repositories/profile_repository.dart';
import 'package:taxzilla_app/modules/profile/domain/usecases/profile_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class ProfileUsecaseImpl implements ProfileUsecase {
  final ProfileRepository _profileRepository;

  ProfileUsecaseImpl(this._profileRepository);

  @override
  Future<DataResponse<SignOutResult>> signOut() async {
    return await _profileRepository.signOut();
  }

  @override
  Future<DataResponse<UserMfaPreference>> getCurrentMFA() async {
    return await _profileRepository.getCurrentMFA();
  }

  @override
  Future<DataResponse<Uri>> setUpTotp() async {
    return await _profileRepository.setUpTotp();
  }

  @override
  Future<DataResponse> verifyTotp(String code) async {
    return await _profileRepository.verifyTotp(code);
  }
}
