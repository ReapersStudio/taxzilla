import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/widgets/reasons_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class RejectDocumentConfirmationDialogForOngoing
    extends GetView<OngoingTaskController> {
  final String name;
  final Function() onReject;

  const RejectDocumentConfirmationDialogForOngoing({
    super.key,
    required this.name,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.document,
        title: TrConstants.document.tr,
        subTitle: 'Are you sure to Reject $name?',
        buttonLabel: TrConstants.reject.tr,
        onPressed: onReject,
        isLoading: controller.isApprovingOrRejecting.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
        body: controller.isInitializing.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ReasonsLabeledDropdown(
                    hint: 'Select Reason',
                    labelName: TrConstants.reason.tr,
                    dropdownState: controller.reasonDropdownState.value,
                    selectedValue: controller.selectedReason?.value,
                    isRequired: true,
                    type: ReasonType.documentRejected,
                    onSelected: controller.onSelectReason,
                  ),
                  if (controller.selectedReason?.value.reason == 'Other') ...[
                    16.vspace,
                    LabeledTextField(
                      keyboardType: TextInputType.multiline,
                      labelName: TrConstants.customReason.tr,
                      fieldHintText: TrConstants.enterTheReason.tr,
                      textFieldState: controller.reasonState.value,
                      isRequired: true,
                      minLines: 3,
                      maxLines: 3,
                    ),
                  ]
                ],
              ),
      ),
    );
  }
}
