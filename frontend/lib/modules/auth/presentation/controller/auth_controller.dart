import 'dart:io';

import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/fcm/fcm_usecase.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/data/networks/dio_manager.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class AuthController extends GetxController {
  final AuthUsecase _authUsecase;
  final FcmUsecase _fcmUsecase;
  final UsersUsecase _usersUsecase;
  final DioManager _dioManager;

  Rx<AuthSession>? authSession;
  RxBool isCheckingAuthState = false.obs;
  RxBool showGetStartedButton = false.obs;

  RxString title = TrConstants.accessNeedToProceed.tr.obs;
  RxString message = ''.obs;
  RxBool isRegistered = false.obs;
  RxBool isRefreshing = false.obs;
  RxBool isSigningOut = false.obs;

  RxBool isAddingFcm = false.obs;
  RxBool isRemovingFcm = false.obs;

  RxBool isUpdatingVerificationStatus = false.obs;

  AuthController(
    this._authUsecase,
    this._fcmUsecase,
    this._dioManager,
    this._usersUsecase,
  );

  @override
  void onInit() {
    super.onInit();
    checkAuthState();

    askNotificationPermission();
  }

  void askNotificationPermission() async {
    if (kIsWeb || !Platform.isLinux) {
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      NotificationSettings permission = await messaging.requestPermission();

      if (permission.authorizationStatus == AuthorizationStatus.denied) {
        Get.context?.showError('Notification Permission Denied..!');
      }
    }
  }

  Future<void> checkAuthState({bool isFromSignIn = false}) async {
    if (isCheckingAuthState.value) return;

    isCheckingAuthState(true);

    await Future.delayed(2.seconds);

    final DataResponse<AuthSession> response =
        await _authUsecase.getAuthSession();

    if (response.status.isNotSuccess || response.data?.isSignedIn != true) {
      isCheckingAuthState(false);
      showGetStartedButton(true);
      if (!Get.currentRoute.contains(AppRoutes.login)) {
        Get.offAllNamed(AppRoutes.login);
      }
      return;
    }

    if (response.data is CognitoAuthSession) {
      final cognitoAuthSession = response.data as CognitoAuthSession;
      if (cognitoAuthSession.userSubResult is AWSErrorResult) {
        isCheckingAuthState(false);
        return await signOut();
      }
    }

    setAuthSession(response.data);
    await refreshToken(isFromSignIn: isFromSignIn);
  }

  Future<void> refreshToken({bool isFromSignIn = false}) async {
    if (isRefreshing.value) {
      isCheckingAuthState(false);
      return;
    }

    isRefreshing.value = true;
    final DataResponse<String> response =
        await _authUsecase.getToken(refresh: true);

    if (response.status.isNotSuccess || response.data == null) {
      isRefreshing.value = false;
      isCheckingAuthState(false);
      return;
    }

    isRefreshing.value = false;
    _dioManager.addInterceptor(response.data!);
    await checkAccountStatus(response.data!, isFromSignIn: isFromSignIn);
  }

  Future<void> checkAccountStatus(String token,
      {bool isFromSignIn = false}) async {
    final DataResponse<CognitoUser> userResponse =
        await _authUsecase.getCognitoUser();
    final CognitoUser? user = userResponse.data;

    if (Get.currentRoute != AppRoutes.login && user == null) {
      isCheckingAuthState(false);
      isRefreshing.value = false;
      return await signOut();
    }

    isRegistered.value = user?.isApproved == true;

    message.value = user?.isApproved != true
        ? TrConstants.registrationUnderReviewMessage.tr
        : user?.isEmployee != true
            ? TrConstants.doNotHaveAccessThisPortal.tr
            : '';

    title.value = user?.isApproved != true
        ? TrConstants.waitingForApproval.tr
        : user?.isEmployee != true
            ? TrConstants.accessNeedToProceed.tr
            : '';

    if (user?.emailVerified != true) {
      isRefreshing.value = false;
      isCheckingAuthState(false);
      return Get.offAndToNamed(AppRoutes.verifyUser);
    }

    if (user?.isApproved != true &&
        !Get.currentRoute.contains('accountStatus')) {
      isRefreshing.value = false;
      isCheckingAuthState(false);
      await updateVerificationStatus();
      return Get.offAndToNamed(AppRoutes.accountStatus);
    }

    if (isFromSignIn) await addFCMToken();
    isRefreshing.value = false;
    isCheckingAuthState(false);

    if (user?.isApproved == true && !Get.currentRoute.contains('app')) {
      showGetStartedButton(false);
      isCheckingAuthState(false);
      return Get.offAndToNamed(AppRoutes.dashboard);
    }
  }

  Future<void> updateVerificationStatus() async {
    if (isUpdatingVerificationStatus.value) return;

    isUpdatingVerificationStatus.value = true;

    final userResponse = await _authUsecase.getUserId();
    if (userResponse.data == null) {
      isUpdatingVerificationStatus.value = false;
      return;
    }

    await _usersUsecase.updateVerificationStatus(id: userResponse.data!);

    isUpdatingVerificationStatus.value = false;
  }

  void setAuthSession(AuthSession? session) {
    if (session == null || authSession?.value == session) return;

    if (authSession == null) {
      authSession = session.obs;
      return;
    }

    authSession!.value = session;
  }

  Future<void> addFCMToken() async {
    if (isAddingFcm.value) return;
    isAddingFcm.value = true;

    final response = await _fcmUsecase.addFcmToken();
    isAddingFcm.value = false;

    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message);
    }
  }

  Future<void> removeFCMToken() async {
    if (isRemovingFcm.value) return;
    isRemovingFcm.value = true;

    await _fcmUsecase.removeFcmToken();
    isRemovingFcm.value = false;
  }

  Future<void> signOut() async {
    if (isSigningOut.value) return;

    isSigningOut.value = true;

    await removeFCMToken();
    final DataResponse<SignOutResult> result = await _authUsecase.signOut();

    isSigningOut.value = false;

    if (result.status.isNotSuccess) {
      return Get.context?.showError(result.message);
    }

    return Get.offAllNamed(AppRoutes.login);
  }
}
