import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class FcmUsecase {
  Future<DataResponse> addFcmToken();

  Future<DataResponse> removeFcmToken();

  Future<DataResponse<String>> getFcmToken();
}
