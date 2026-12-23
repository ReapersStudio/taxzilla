import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

part 'data_response.g.dart';

@optionalTypeArgs
@JsonSerializable(genericArgumentFactories: true)
class DataResponse<T> {
  Status? status = Status.none;
  T? data;
  dynamic message;
  String? error;

  DataResponse({this.status, this.data, this.message, this.error});

  factory DataResponse.success({T? data, dynamic message}) {
    return DataResponse(
      status: Status.success,
      data: data,
      message: message is List ? message.join('\n') : message,
    );
  }

  factory DataResponse.failure({T? data, dynamic message, String? error}) {
    return DataResponse(
      status: Status.failure,
      data: data,
      message: message is List ? message.join('\n') : message,
      error: error,
    );
  }

  factory DataResponse.fromHttpResponse(
    HttpResponse<DataResponse<T>> httpResponse,
  ) {
    return DataResponse(
      status: httpResponse.response.statusCode.toStatus(),
      data: httpResponse.data.data,
      message: httpResponse.data.message is List
          ? (httpResponse.data.message as List).join('\n')
          : httpResponse.data.message,
      error: httpResponse.data.error,
    );
  }

  factory DataResponse.fromDioException(DioException dioException) {
    final status =
        dioException.response?.statusCode.toStatus() ?? Status.failure;
    final Map<String, dynamic>? responseData =
        dioException.response?.data is Map<String, dynamic>
        ? dioException.response!.data as Map<String, dynamic>
        : null;
    final dynamic responseMessage = responseData?['message'];
    final bool isNetworkFailure =
        dioException.type == DioExceptionType.connectionError ||
        dioException.type == DioExceptionType.connectionTimeout ||
        dioException.type == DioExceptionType.receiveTimeout ||
        dioException.type == DioExceptionType.sendTimeout ||
        dioException.response == null;

    return DataResponse(
      status: status,
      data: responseData?['data'],
      message: status == Status.permissionDenied
          ? TrConstants.permissionDenied.tr
          : isNetworkFailure
          ? 'Unable to connect to ${ApiRoutes.baseUrl}. '
                'Make sure the API server is running and accepts requests from this app.'
          : responseMessage is List
          ? responseMessage.join('\n')
          : responseMessage ?? 'Server Error',
      error: responseData?['error'],
    );
  }

  factory DataResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$DataResponseFromJson(json, fromJsonT);
}
