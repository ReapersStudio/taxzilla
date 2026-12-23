// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
// import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/reject_request_reason_card.dart';
// import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
// import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
// import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
// import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
// import 'package:uicons/uicons.dart';

// class RejectCancelJobRequestReasonDialog
//     extends GetView<OngoingTaskController> {
//   const RejectCancelJobRequestReasonDialog({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Obx(
//       () => TasAlertDialogBox(
//         icon: UIcons.regularRounded.ticket,
//         title: TrConstants.rejectRequest.tr,
//         subTitle: 'Are you sure to reject the job cancel request?',
//         buttonLabel: TrConstants.confirm.tr,
//         onPressed: controller.rejectCancelJobRequest,
//         isLoading: controller.isRejectingCancelJobRequest.value,
//         backButtonText: TrConstants.cancel.tr,
//         buttonColor: AppColors.errorColor,
//         body: controller.isFetchingJob.value
//             ? const Center(child: CircularProgressIndicator())
//             : RejectRequestReasonCard(
//                 reasonDropdownState:
//                     controller.rejectCancelJobReasonDropdownState.value,
//                 reasonState: controller.rejectCancelJobReasonState.value,
//                 onSelectReason: controller.onSelectRejectReason,
//                 selectedReason: controller.selectedRejectReason?.value,
//                 reasonType: ReasonType.cancelRejection,
//               ),
//       ),
//     );
//   }
// }
