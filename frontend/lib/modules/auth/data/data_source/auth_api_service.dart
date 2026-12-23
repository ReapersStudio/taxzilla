import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/auth/data/model/register_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class AuthApiService {
  final Dio _dio;
  final String? baseUrl;

  AuthApiService(this._dio, {this.baseUrl});

  Future<HttpResponse<DataResponse<dynamic>>> register(RegisterRequest body) async {
    const String path = ApiRoutes.registerUser;
    final String url = (baseUrl ?? ApiRoutes.baseUrl) + path;

    try {
      final response = await _dio.post(
        url,
        data: body.toJson(),
      );

      final dataResponse = DataResponse<dynamic>.fromJson(
        response.data,
        (json) => json,
      );

      return HttpResponse(dataResponse, response);
    } on DioException catch (_) {
       rethrow;
    }
  }

  Future<String> resolveUsername(String identifier) async {
    const String path = ApiRoutes.resolveAuthUsername;
    final String url = (baseUrl ?? ApiRoutes.baseUrl) + path;

    try {
      final response = await _dio.post(
        url,
        data: {'identifier': identifier},
      );

      final Object? payload = response.data;
      final Map<String, dynamic>? responseMap =
          payload is Map<String, dynamic> ? payload : null;
      final Object? data = responseMap?['data'];
      final Map<String, dynamic>? dataMap =
          data is Map<String, dynamic> ? data : null;
      final Object? username = dataMap?['username'];

      if (username is String && username.isNotEmpty) {
        return username;
      }

      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Username resolution failed',
      );
    } on DioException catch (_) {
      rethrow;
    }
  }
}
