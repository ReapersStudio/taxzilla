import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:sentry_dio/sentry_dio.dart';
import 'package:taxzilla_app/shared/data/networks/interceptor.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class DioManager {
  late final Dio _dio;

  DioManager() {
    _dio = Dio(
      BaseOptions(baseUrl: ApiRoutes.baseUrl),
    );
    _dio.addSentry();
  }

  Dio get dio => _dio;

  void updateBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  void addInterceptor(String token) {
    if (kDebugMode) {
      _dio.interceptors.add(PrettyDioLogger(requestBody: true));
    }
    _dio.interceptors.add(CustomInterceptor(token));
  }

  void updateBearerToken(String token) {
    CustomInterceptor(token).updateToken(token);
  }

  void removeInterceptor() {
    _dio.interceptors.clear(keepImplyContentTypeInterceptor: false);
  }
}
