import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/permission_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/activate_deactivate_designation_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DesignationController extends GetxController {
  final DesignationsUsecase _designationsUseCase;
  final DashboardController _dashboardController;
  final PermissionController _permissionController;
  final EventService _eventService;

  RxString id = ''.obs;

  Rx<Designation>? designation;
  RxBool isFetchingDesignation = false.obs;
  RxBool isInvalidObjectId = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> totalEmployeeState = TextFieldState().obs;
  RxBool isUpdatingDesignation = false.obs;
  RxBool isActivatingOrDeactivating = false.obs;
  RxBool isEdit = false.obs;

  RxBool isApplyingPermissions = false.obs;

  DesignationController(
    this._designationsUseCase,
    this._dashboardController,
    this._permissionController,
    this._eventService,
  );

  @override
  void onInit() async {
    super.onInit();

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    getDesignationDetail();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getDesignationDetail() {
    if (isValidObjectId(id.value)) {
      getDesignationDetailsById(id.value);
      return;
    }

    isInvalidObjectId.value = true;
  }

  Future<void> getDesignationDetailsById(String id) async {
    if (isFetchingDesignation.value) return;

    isFetchingDesignation.value = true;

    final DataResponse<Designation> response =
        await _designationsUseCase.getDesignationDetailsById(id);

    if (response.status.isNotSuccess) {
      isFetchingDesignation.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    _permissionController.setDesignationPermissions(
        response.data?.permissions, id);
    setDesignation(response.data);
    isFetchingDesignation.value = false;
  }

  void setDesignation(Designation? data) {
    if (data == null) return;

    nameState.value.controller.text = data.name ?? '';
    totalEmployeeState.value.controller.text =
        data.totalEmployees?.toString() ?? '';

    if (designation == null) {
      designation = data.obs;
      return;
    }
    designation!.value = data;
  }

  Future<void> deactivateDesignation(String id) async {
    final response = await _designationsUseCase.getDesignationDetailsById(id);
    if (response.status.isSuccess) {
      return;
    }
    if (response.status.isFailure) {
      return;
    }
  }

  bool get isUpdatingDesignationValid {
    if (isUpdatingDesignation.value) return false;

    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.designationNameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  void updateDesignation() async {
    if (designation == null || !isUpdatingDesignationValid) return;

    isUpdatingDesignation.value = true;

    final DataResponse<Designation> response = await _designationsUseCase
        .updateDesignation(id: designation!.value.id, name: nameState.text);

    handleResponse(response);
  }

  void handleResponse(DataResponse<Designation> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isUpdatingDesignation.value = false;
      isActivatingOrDeactivating(false);
      return Get.context?.showError(title ?? (TrConstants.updateDesignation.tr),
          message: response.message ?? '');
    }

    _eventService.addEvent(AppEvents.designationUpdated);
    Get.context?.showSuccess(response.message ?? '');
    clear();
    getDesignationDetail();
  }

  void onActivateDeactivate(String designationId) async {
    if (designation == null) return;

    Get.dialog(
      ActivateDeactivateDesignationDialog(
        name: designation!.value.name ?? '',
        isActive: designation!.value.isActive == true,
        onConfirm: () => activateOrDeactivate(designation!.value),
      ),
    );
  }

  void activateOrDeactivate(Designation designation) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;
    final DataResponse<Designation> response = designation.isActive == true
        ? await _designationsUseCase.deactivateDesignation(designation.id)
        : await _designationsUseCase.activateDesignation(designation.id);

    handleResponse(response,
        title: designation.isActive == true
            ? TrConstants.deactivateDesignation.tr
            : TrConstants.activateDesignation.tr);
  }

  void applyToAllEmployees() async {
    if (designation == null || isApplyingPermissions.value) return;

    isApplyingPermissions.value = true;

    final response = await _designationsUseCase
        .applyDesignationPermissions(designation!.value.id);

    if (response.status.isNotSuccess) {
      isApplyingPermissions.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isApplyingPermissions.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  void clear() {
    nameState.clear();
    isUpdatingDesignation.value = false;
    isActivatingOrDeactivating.value = false;
    isEdit.value = false;
  }

  void onEdit() {
    isEdit.toggle();

    if (!isEdit.value) {
      setDesignation(designation?.value);
      return;
    }
  }
}
