import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class CreateDocumentService {
  final Dio dio;

  CreateDocumentService(this.dio);

  Future<DataResponse<MessageResponse>> createFile(
      CreateFileRequest request) async {
    try {
      final Response response = await dio.post(
        ApiRoutes.createFile,
        data: request.toFormData(),
      );

      return DataResponse(
        status: response.statusCode == 200 || response.statusCode == 201
            ? Status.success
            : Status.failure,
        data: MessageResponse.fromJson(response.data),
        message: response.statusMessage,
      );
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
