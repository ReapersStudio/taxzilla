import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/data/repositories_impl/password_repository_impl.dart';
import 'package:taxzilla_app/modules/auth/domain/repositories/password_repositiry.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/countries_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/districts_bindings.dart';
import 'package:taxzilla_app/modules/options/presentation/bindings/states_bindings.dart';
import 'package:taxzilla_app/modules/profile/data/repositories_impl/profile_repository_impl.dart';
import 'package:taxzilla_app/modules/profile/domain/repositories/profile_repository.dart';
import 'package:taxzilla_app/modules/profile/domain/usecases/profile_usecase.dart';
import 'package:taxzilla_app/modules/profile/domain/usecases/profile_usecase_impl.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';

class ProfileBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    CountriesBindings().dependencies();
    StatesBindings().dependencies();
    DistrictsBindings().dependencies();

    Get.lazyPut<ProfileRepository>(
      () => ProfileRepositoryImpl(),
      fenix: true,
    );

    Get.lazyPut<ProfileUsecase>(
      () => ProfileUsecaseImpl(Get.find()),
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

    Get.lazyPut<ProfileController>(
      () => ProfileController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
