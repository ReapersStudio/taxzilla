import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/data/repositories_impl/password_repository_impl.dart';
import 'package:taxzilla_app/modules/auth/data/repositories_impl/sign_in_respository_impl.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/password_repositiry.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/sign_in_repository.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase_impl.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/sign_in/sign_in_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/sign_in/sign_in_usecase_impl.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/new_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';

class LoginBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<SignInRepository>(
      () => SignInRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut<SignInUsecase>(
      () => SignInUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<PasswordRepository>(
      () => PasswordRepositoryImpl(Get.find()),
      fenix: true,
    );
    Get.lazyPut<PasswordUsecase>(
      () => PasswordUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<SignInController>(
      () => SignInController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<NewPasswordController>(
      () => NewPasswordController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
