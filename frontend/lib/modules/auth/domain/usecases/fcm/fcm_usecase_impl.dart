import 'package:flutter/foundation.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/add_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/remove_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/fcm_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/fcm/fcm_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

class FcmUsecaseImpl implements FcmUsecase {
  final FcmRepository _fcmRepository;
  final AuthUsecase _authUsecase;

  FcmUsecaseImpl(this._fcmRepository, this._authUsecase);

  @override
  Future<DataResponse> addFcmToken() async {
    try {
      final deviceResponse = await _authUsecase.getCurrentUserDevice();
      final userResponse = await _authUsecase.getUserId();
      final token = await getFcmToken();

      final deviceId = deviceResponse.data?.id;
      final userId = userResponse.data;
      final platform = getPlatform();

      if (userId == null) {
        return DataResponse.failure(message: 'User not found');
      }

      if (token.status.isNotSuccess) {
        
        return token;
      }

      AddFcmTokenRequest request = AddFcmTokenRequest(
          deviceId: deviceId, fcmToken: token.data, platform: platform);
      return _fcmRepository.addFcmToken(id: userId, request: request);
    } on Exception catch (e) {
      return DataResponse.failure(message: e.toString());
    }
  }

  @override
  Future<DataResponse> removeFcmToken() async {
    final userResponse = await _authUsecase.getUserId();
    final token = await getFcmToken();
    final userId = userResponse.data;

    if (userId == null) {
      return DataResponse.failure(message: 'User not found');
    }

    RemoveFcmTokenRequest request = RemoveFcmTokenRequest(fcmToken: token.data);
    return _fcmRepository.removeFcmToken(id: userId, request: request);
  }

  @override
  Future<DataResponse<String>> getFcmToken() async {
    return await _fcmRepository.getFcmToken();
  }
}

String getPlatform() {
  if (kIsWeb) return 'web';

  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return 'android';
    case TargetPlatform.iOS:
      return 'ios';
    case TargetPlatform.macOS:
      return 'macos';
    case TargetPlatform.windows:
      return 'windows';
    case TargetPlatform.linux:
      return 'linux';
    case TargetPlatform.fuchsia:
      return 'fuchsia';
  }
}
