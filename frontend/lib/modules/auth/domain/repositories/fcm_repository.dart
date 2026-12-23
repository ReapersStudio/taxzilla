import 'package:taxzilla_app/modules/auth/data/model/request/add_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/remove_fcm_token_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class FcmRepository {
  Future<DataResponse> addFcmToken(
      {required String id, required AddFcmTokenRequest request});

  Future<DataResponse> removeFcmToken(
      {required String id, required RemoveFcmTokenRequest request});

  Future<DataResponse<String>> getFcmToken();
}
