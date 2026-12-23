import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiry_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/widgets/follow_up_reason_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class UpdateFollowUpReasonDialog extends GetView<EnquiryController> {
  final DateTime? date;

  const UpdateFollowUpReasonDialog({
    super.key,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.calendar,
        title: TrConstants.changeFollowUpDate.tr,
        subTitle:
            'Are you sure to change Follow Up Data to ${date.toDDMMMYYYYWithSpace}?',
        buttonLabel: TrConstants.change.tr,
        onPressed: () => controller.updateFollowUpDate(date),
        isLoading: controller.isUpdatingFollowUpDate.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
        body: controller.isFetchingEnquiry.value
            ? const Center(child: CircularProgressIndicator())
            : FollowUpReasonCard(
                followupReasonDropdownState:
                    controller.followupReasonDropdownState.value,
                followupReasonState: controller.followupReasonState.value,
                onSelectFollowUpReason: controller.onSelectFollowUpReason,
              ),
      ),
    );
  }
}
