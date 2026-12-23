import 'dart:developer';
import 'dart:io';

import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:dio/dio.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/fcm_api_service.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/add_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/remove_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/fcm_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';

class FcmRepositoryImpl implements FcmRepository {
  final FCMApiService _fcmApiService;

  FcmRepositoryImpl(this._fcmApiService);

  @override
  Future<DataResponse> addFcmToken(
      {required String id, required AddFcmTokenRequest request}) async {
    try {
      final response = await _fcmApiService.addFcmToken(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> removeFcmToken(
      {required String id, required RemoveFcmTokenRequest request}) async {
    try {
      final response = await _fcmApiService.removeFcmToken(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<String>> getFcmToken() async {
    try {
      if (kIsWeb || !Platform.isLinux) {
        FirebaseMessaging messaging = FirebaseMessaging.instance;
        NotificationSettings permission = await messaging.requestPermission();

        if (permission.authorizationStatus == AuthorizationStatus.authorized) {
          String? token =
              await messaging.getToken(vapidKey: AppConstants.vapidKey);

          if (kDebugMode) log('Tag: FCM Token: $token');
          return DataResponse.success(
              data: token, message: 'Token Fetched Successfully..!');
        } else {
          return DataResponse.failure(
              message: 'Notification Permission Denied!');
        }
      } else {
        return DataResponse.failure(message: 'Platform not supported..!');
      }
    } on AuthException catch (e) {
      return DataResponse.failure(message: e.message);
    }
  }
}
