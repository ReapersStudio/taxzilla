import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/data/data_sources/remote/users_api_service.dart';
import 'package:taxzilla_app/modules/home/data/repositories_impl/users_repository_impl.dart';
import 'package:taxzilla_app/modules/home/domain/repositories/users_repository.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase_impl.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_dropdown_controller.dart';
import 'package:taxzilla_app/modules/users/presentation/controllers/create_user_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/profile_picture_service.dart';

class UsersBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<UsersApiService>(
      () => UsersApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<ProfilePictureService>(
      () => ProfilePictureService(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<UsersRepository>(
      () => UsersRepositoryImpl(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<UsersUsecase>(
      () => UsersUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<UsersDropdownController>(
      () => UsersDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CreateUserController>(
      () => CreateUserController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
