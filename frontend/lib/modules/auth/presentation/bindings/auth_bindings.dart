import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/auth_api_service.dart';
import 'package:taxzilla_app/modules/auth/data/data_source/fcm_api_service.dart';
import 'package:taxzilla_app/modules/auth/data/repositories_impl/auth_respository_impl.dart';
import 'package:taxzilla_app/modules/auth/data/repositories_impl/fcm_repository_impl.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/auth_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/fcm_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase_impl.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/fcm/fcm_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/fcm/fcm_usecase_impl.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/modules/users/presentation/bindings/users_binding.dart';
import 'package:taxzilla_app/shared/presentation/controller/internet_connectivity_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/verify_user_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/signup_controller.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class AuthBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<AuthApiService>(
      () => AuthApiService(Get.find()),
      fenix: true,
    );
    Get.put<AuthRepository>(
      AuthRepositoryImpl(Get.find<AuthApiService>()),
      permanent: true,
    );
    Get.put<AuthUsecase>(
      AuthUsecaseImpl(Get.find()),
      permanent: true,
    );

    Get.lazyPut<FCMApiService>(
      () => FCMApiService(Get.find(), baseUrl: ApiRoutes.baseUrl),
      fenix: true,
    );
    Get.lazyPut<FcmRepository>(
      () => FcmRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut<FcmUsecase>(
      () => FcmUsecaseImpl(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    await UsersBindings().dependencies();
    Get.put<AuthController>(
      AuthController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<InternetConnectivityController>(
      InternetConnectivityController(),
      permanent: true,
    );

    await UsersBindings().dependencies();

    Get.lazyPut<VerifyUserController>(
      () => VerifyUserController(Get.find(), Get.find(), Get.find()),
      fenix: true,
    );
    Get.lazyPut<SignupController>(
      () => SignupController(Get.find()),
      fenix: true,
    );
  }
}
