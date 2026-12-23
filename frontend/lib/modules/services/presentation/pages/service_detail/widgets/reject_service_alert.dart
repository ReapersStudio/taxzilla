import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/dropdown/services_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class RejectServiceAlert extends GetView<ServiceController> {
  const RejectServiceAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.exclamation,
        title: TrConstants.rejectRegistration.tr,
        subTitle:
            'Are you sure to Reject ${controller.service?.value.name ?? 'Service'}?',
        buttonLabel: TrConstants.reject.tr,
        onPressed: controller.rejectService,
        isLoading: controller.isRejecting.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
        body: ServicesLabeledDropdown(
          labelName: TrConstants.replaceEnquiriesWith.tr,
          hint: TrConstants.selectApprovedServiceToMigrate.tr,
          dropdownState: controller.serviceForMigrationState.value,
          selectedValue: controller.selectedServiceForMigration?.value,
          isRequired: true,
          showApprovedServiceOnly: true,
          onSelected: controller.onSelectServiceForReject,
        ),
      ),
    );
  }
}
