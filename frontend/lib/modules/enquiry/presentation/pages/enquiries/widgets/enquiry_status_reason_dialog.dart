import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/widgets/enquiry_reason_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class EnquiryStatusReasonDialog extends GetView<EnquiriesController> {
  final String enquiryId;
  final String? statusId;

  const EnquiryStatusReasonDialog({
    super.key,
    required this.enquiryId,
    this.statusId,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.ticket,
        title: TrConstants.changeEnquiryStatus.tr,
        subTitle: 'Are you sure to change Enquiry Status?',
        buttonLabel: TrConstants.change.tr,
        onPressed: () => controller.onEnquiryStatusChange(statusId, enquiryId),
        isLoading: controller.isChangingEnquiryStatus.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
        body: controller.isFetchingEnquiries.value
            ? const Center(child: CircularProgressIndicator())
            : EnquiryReasonCard(
                enquiryReasonDropdownState:
                    controller.enquiryReasonDropdownState.value,
                enquiryReasonState: controller.enquiryReasonState.value,
                onSelectEnquiryReason: controller.onSelectEnquiryReason,
                selectedEnquiryReason: controller.selectedEnquiryReason?.value,
              ),
      ),
    );
  }
}
