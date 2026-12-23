// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/reject_request_reason_card.dart';
// import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
// import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
// import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
// import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
// import 'package:uicons/uicons.dart';

// class RevertStatusReasonDialog extends GetView<OngoingController> {
//   final String jobId;
//   final String status;

//   const RevertStatusReasonDialog({
//     super.key,
//     required this.jobId,
//     required this.status,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => TasAlertDialogBox(
//         icon: UIcons.regularRounded.ticket,
//         title: TrConstants.revertJobStatus.tr,
//         subTitle: 'Are you sure to revert the job status?',
//         buttonLabel: TrConstants.confirm.tr,
//         onPressed: () => controller.revertJobStatusRequest(jobId, status),
//         isLoading: controller.isRevertingJobStatus.value,
//         backButtonText: TrConstants.cancel.tr,
//         buttonColor: AppColors.errorColor,
//         body: controller.isFetchingJobs.value
//             ? const Center(child: CircularProgressIndicator())
//             : RejectRequestReasonCard(
//                 reasonDropdownState:
//                     controller.revertJobStatusReasonDropdownState.value,
//                 reasonState: controller.revertJobStatusReasonState.value,
//                 onSelectReason: controller.onSelectRevertReason,
//                 selectedReason: controller.selectedRevertReason?.value,
//                 reasonType: ReasonType.jobStatusRevert,
//               ),
//       ),
//     );
//   }
// }
