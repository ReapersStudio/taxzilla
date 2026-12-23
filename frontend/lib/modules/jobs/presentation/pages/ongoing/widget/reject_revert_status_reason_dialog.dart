// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/reject_request_reason_card.dart';
// import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
// import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
// import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
// import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
// import 'package:uicons/uicons.dart';

// class RejectRevertStatusReasonDialog extends GetView<OngoingController> {
//   final String jobId;

//   const RejectRevertStatusReasonDialog({
//     super.key,
//     required this.jobId,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => TasAlertDialogBox(
//         icon: UIcons.regularRounded.ticket,
//         title: TrConstants.rejectRevertJobStatus.tr,
//         subTitle: 'Are you sure to reject the revert job status?',
//         buttonLabel: TrConstants.confirm.tr,
//         onPressed: () => controller.rejectRevertJobStatusRequest(jobId),
//         isLoading: controller.isRejectingRevertJobStatus.value,
//         backButtonText: TrConstants.cancel.tr,
//         buttonColor: AppColors.errorColor,
//         body: controller.isFetchingJobs.value
//             ? const Center(child: CircularProgressIndicator())
//             : RejectRequestReasonCard(
//                 reasonDropdownState:
//                     controller.rejectRevertJobStatusReasonDropdownState.value,
//                 reasonState: controller.rejectRevertJobStatusReasonState.value,
//                 onSelectReason: controller.onSelectRejectRevertReason,
//                 selectedReason: controller.selectedRejectRevertReason?.value,
//                 reasonType: ReasonType.jobRevertRejection,
//               ),
//       ),
//     );
//   }
// }
