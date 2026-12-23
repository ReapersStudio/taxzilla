import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/configs.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/roles.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ConfigsRolesTabController extends GetxController {
  final ConfigsUsecase _configsUsecase;
  final ConfigsController _configsController;
  final EventService _eventService;

  Rx<TextFieldState> adminState = TextFieldState().obs;
  Rx<Designation>? admin;
  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<Designation>? cro;

  RxBool isUpdatingRoles = false.obs;
  RxBool isInitializing = false.obs;

  ConfigsRolesTabController(
    this._configsUsecase,
    this._configsController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    _eventService.listenEvent(AppEvents.configsFetched, () => setRoles());
  }

  void updateRoles() async {
    if (isUpdatingRoles.value) return;

    isUpdatingRoles.value = true;

    DataResponse<Configs> response = await _configsUsecase.updateRoles(
      admin: admin?.value.id,
      cro: cro?.value.id,
    );

    if (response.status.isNotSuccess) {
      isUpdatingRoles.value = false;
      Get.context?.showError(response.message ?? 'Try again!');
      return;
    }

    _eventService.addEvent(AppEvents.configsUpdated);
    Get.context?.showSuccess(response.message ?? 'Success');
    isUpdatingRoles.value = false;
  }

  void setRoles() {
    isInitializing.value = true;
    Roles? roles = _configsController.configs?.value.roles;

    if (roles != null) {
      if (roles.admin != null) onSelectAdmin(Designation(id: roles.admin!));
      if (roles.cro != null) onSelectCRO(Designation(id: roles.cro!));
    }
    isInitializing.value = false;
  }

  void onSelectCRO(Designation? designation) {
    if (designation == null) return;

    croState.value.controller.text = designation.name ?? '';

    if (cro == null) {
      cro = designation.obs;
      return;
    }

    cro!.value = designation;
  }

  void onSelectAdmin(Designation? designation) {
    if (designation == null) return;

    adminState.value.controller.text = designation.name ?? '';

    if (admin == null) {
      admin = designation.obs;
      return;
    }

    admin!.value = designation;
  }
}
