import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/reason/reasons_usecase.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/deactivate_reason_confirmation_dialog.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ReasonsController extends GetxController {
  final ReasonsUsecase _reasonsUsecase;

  RxBool isFetchingReasons = false.obs;
  RxList<Reason> reasons = <Reason>[].obs;
  RxList<Reason> documentRejectedReasons = <Reason>[].obs;
  RxList<Reason> enquiryCancelledReasons = <Reason>[].obs;
  RxList<Reason> enquiryFollowupReasons = <Reason>[].obs;
  RxList<Reason> jobCancelledReasons = <Reason>[].obs;

  /// Create
  Rx<TextFieldState> reasonState = TextFieldState().obs;
  Rx<ReasonType>? reasonType;
  RxBool isCreatingReason = false.obs;
  RxBool showCloseButton = true.obs;
  RxBool isEdit = false.obs;

  RxBool isDeactivating = false.obs;

  /// For Edit
  Rx<Reason>? selectedReason;

  ReasonsController(this._reasonsUsecase);

  @override
  void onInit() {
    super.onInit();

    getReasons();
  }

  void getReasons() async {
    if (isFetchingReasons.value) return;

    isFetchingReasons.value = true;

    final response = await _reasonsUsecase.getReasons();

    if (response.status.isNotSuccess) {
      isFetchingReasons.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    setResons(response.data ?? []);
    isFetchingReasons.value = false;
  }

  void setResons(List<Reason> list) {
    reasons.value = list;

    documentRejectedReasons.value = list
        .where((e) => e.type.toReasonType() == ReasonType.documentRejected)
        .toList();
    enquiryCancelledReasons.value = list
        .where((e) => e.type.toReasonType() == ReasonType.enquiryCancelled)
        .toList();
    enquiryFollowupReasons.value = list
        .where((e) => e.type.toReasonType() == ReasonType.enquiryFollowup)
        .toList();
    jobCancelledReasons.value = list
        .where((e) => e.type.toReasonType() == ReasonType.jobCancelled)
        .toList();
  }

  bool get _isReasonValid {
    if (reasonState.text.isEmpty) {
      reasonState.error('Reason cannot be Empty');
      return false;
    }
    reasonState.clearError();

    return true;
  }

  bool get _isCreateReasonValid {
    if (reasonState.text.isEmpty) {
      reasonState.error('Reason cannot be Empty');
      return false;
    }
    reasonState.clearError();

    if (reasonType == null) {
      Get.context?.showError('Unable to find Reason Type');
      return false;
    }

    return true;
  }

  void createOrUpdateReason() {
    return isEdit.value ? updateReason() : createReason();
  }

  void createReason() async {
    if (isCreatingReason.value || !_isCreateReasonValid) return;

    isCreatingReason.value = true;

    final response = await _reasonsUsecase.createReason(
        reason: reasonState.text, type: reasonType!.value.id);

    if (response.status.isNotSuccess) {
      isCreatingReason.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isCreatingReason.value = false;
    Get.context?.showSuccess(response.message ?? '');
    clear();
    getReasons();
  }

  void updateReason() async {
    if (selectedReason == null) {
      return Get.context?.showError('Select Reason to Updte');
    }

    if (isCreatingReason.value || !_isReasonValid) return;

    isCreatingReason.value = true;

    final response = await _reasonsUsecase.updateReason(
        id: selectedReason!.value.id,
        reason: reasonState.text,
        type: reasonType!.value.id);

    if (response.status.isNotSuccess) {
      isCreatingReason.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isCreatingReason.value = false;
    Get.context?.showSuccess(response.message ?? '');
    clear();
    getReasons();
  }

  void onDeactivate(Reason reason) {
    Get.dialog(
      DeactivateReasonConfirmationDialog(
        name: reason.reason ?? '',
        onDeactivate: () => deactivateReason(reason.id),
      ),
    ).whenComplete(() {
      clear();
      getReasons();
    });
  }

  void deactivateReason(String id) async {
    if (isDeactivating.value) return;
    isDeactivating.value = true;

    final response = await _reasonsUsecase.deactivateReason(id);

    if (response.status.isNotSuccess) {
      isDeactivating.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    Get.back();
    return Get.context?.showSuccess(response.message ?? '');
  }

  List<Reason> getReasonsOfType(ReasonType type) {
    switch (type) {
      case ReasonType.documentRejected:
        return documentRejectedReasons;

      case ReasonType.enquiryCancelled:
        return enquiryCancelledReasons;

      case ReasonType.enquiryFollowup:
        return enquiryFollowupReasons;

      case ReasonType.jobCancelled:
        return jobCancelledReasons;
    }
  }

  void showTextField(ReasonType type) {
    clear();

    isFetchingReasons.value = true;
    if (reasonType == null) {
      reasonType = type.obs;
      isFetchingReasons.value = false;
      return;
    }

    reasonType!.value = type;
    isFetchingReasons.value = false;
  }

  void selectReasonForEdit(Reason reason) {
    isFetchingReasons.value = true;

    ReasonType? type = reason.type.toReasonType();

    if (type == null) {
      Get.context?.showError('Unable to find Reason Type');
      return;
    }

    showTextField(type);
    isEdit.value = true;
    reasonState.value.controller.text = reason.reason ?? '';
    if (selectedReason == null) {
      selectedReason = reason.obs;
      isFetchingReasons.value = false;
      return;
    }

    selectedReason!.value = reason;
    isFetchingReasons.value = false;
  }

  void clear() {
    reasonState.clear();
    reasonType = null;
    selectedReason = null;
    isEdit.value = false;
    showCloseButton.value = true;
    isCreatingReason.value = false;
    isFetchingReasons.value = false;
    isDeactivating.value = false;
  }

  void onchangedTextfield(String? value) {
    showCloseButton.value = value.isNullOrEmpty;
  }
}
