import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/job_history_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/is_cancelled_layout.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/compliants_layout.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/occurrence_layout.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/close_job_step.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class JobStatusDialog extends StatefulWidget {
  final String jobId;

  const JobStatusDialog({super.key, required this.jobId});

  @override
  State<JobStatusDialog> createState() => _JobStatusDialogState();
}

class _JobStatusDialogState extends State<JobStatusDialog> {
  final JobHistoryController controller =
      Get.put<JobHistoryController>(Get.find());

  @override
  void initState() {
    super.initState();
    controller.getJobDetails(widget.jobId);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Job Status',
            style: Get.textTheme.titleMedium,
          ),
          IconButton(
            onPressed: controller.closeJobStatusDialog,
            icon: Icon(UIcons.regularRounded.cross),
            iconSize: 16,
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: Get.size.height * 0.8,
          maxWidth: Get.size.width * 0.8,
          minWidth: Get.size.width * 0.5,
          minHeight: Get.size.height * 0.6,
        ),
        child: Obx(
          () {
            Job? jobDetail = controller.jobDetail?.value;
            RepeatType? repeatType =
                jobDetail?.repeatType.toRepeatType ?? RepeatType.once;

            return controller.isFetchingJobDetail.value
                ? const Center(child: CircularProgressIndicator.adaptive())
                : jobDetail == null
                    ? const Center(
                        child: Text('Job Not Found'),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              controller.closeJobStep.value ==
                                          CloseJobStep.isCancelled &&
                                      controller.isCancelled.value
                                  ? 'Please specify the reason for cancelling this job.'
                                  : controller.closeJobStep.value ==
                                          CloseJobStep.occurrence
                                      ? 'Please configure next occurrence of this job for this client.'
                                      : controller.closeJobStep.value ==
                                              CloseJobStep.compliant
                                          ? 'Please configure compliant jobs for this job.'
                                          : 'Please configure follow up steps for this job.',
                            ),
                            12.vspace,
                            if (controller.closeJobStep.value ==
                                CloseJobStep.isCancelled) ...[
                              IsCancelledLayout(
                                reasonDropdownState: controller
                                    .cancelJobReasonDropdownState.value,
                                reasonState:
                                    controller.cancelJobReasonState.value,
                                onSelectReason:
                                    controller.onSelectCancelJobReason,
                                selectedReason:
                                    controller.selectedCancelJobReason?.value,
                                isCancelled: controller.isCancelled.value,
                                onChangeIsCancelled:
                                    controller.onChangeIsCancelled,
                              ),
                              12.vspace,
                            ],
                            if (controller.closeJobStep.value ==
                                CloseJobStep.occurrence) ...[
                              OccurrenceLayout(
                                repeatType: repeatType,
                                job: controller.jobDetail?.value,
                                isFetching:
                                    controller.isFetchingJobDetail.value,
                                nextOccurrenceDateState:
                                    controller.nextOccurrenceDateState.value,
                                nextOccurrenceDueDateState:
                                    controller.nextOccurrenceDueDateState.value,
                                onSelectNextOccurrenceDate:
                                    controller.onSelectNextOccurrenceDate,
                                onSelectNextOccurrenceDueDate:
                                    controller.onSelectNextOccurrenceDueDate,
                                onChangeCanRecur: controller.onChangeCanRecur,
                              ),
                              12.vspace,
                            ],
                            if (controller.closeJobStep.value ==
                                CloseJobStep.compliant) ...[
                              CompliantJobsLayout(
                                isDeletingCompliantJobId:
                                    controller.deleteCompliantJobId.value,
                                showEditLayout:
                                    controller.isAddCompliantJob.value ||
                                        controller.isEditCompliantJob.value,
                                compliantJobTextField:
                                    controller.compliantJobTextField.value,
                                onCancelAddOrUpdate:
                                    controller.onCancelAddOrUpdate,
                                errorMessage:
                                    controller.compliantErrorMessage.value,
                                isFetching:
                                    controller.isFetchingCompliantJobs.value,
                                compliantJobs: controller.compliantJobs,
                                onAddCompliantJob: controller.onAddCompliantJob,
                                isCreatingCompliantJob:
                                    controller.isCreatingCompliantJob.value,
                                isDeletingCompliantJob:
                                    controller.isDeletingCompliantJob.value,
                                isUpdatingCompliantJob:
                                    controller.isUpdatingCompliantJob.value,
                                onAddOrUpdateCompliantJob:
                                    controller.onAddOrUpdateCompliantJob,
                                onCreateCompliantJob:
                                    controller.onCreateCompliantJob,
                                onDeleteCompliantJob:
                                    controller.onDeleteCompliantJob,
                                onEditCompliantJob:
                                    controller.onEditCompliantJob,
                                showCreateJob: controller.compliantJob == null,
                                onClearAccount: controller.clearAccount,
                                onClearAgent: controller.clearAgent,
                                onClearService: controller.clearService,
                                onClearVertical: controller.clearVertical,
                                onSelectAccount: controller.onSelectAccount,
                                onSelectAgent: controller.onSelectAgent,
                                onSelectJobDueDate:
                                    controller.onSelectCompliantJobDueDate,
                                onSelectJobStartDate:
                                    controller.onSelectCompliantJobStartDate,
                                onSelectService:
                                    controller.onSelectCompliantService,
                                onSelectVertical: controller.onSelectVertical,
                                width: Get.size.width * 0.5,
                                height: Get.size.height * 0.5,
                              ),
                              12.vspace,
                            ],
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              spacing: 12,
                              children: [
                                SecondaryButton.small(
                                  label: 'Back',
                                  onPressed: controller.onBack,
                                ),
                                PrimaryButton.small(
                                  label: controller.closeJobStep.value ==
                                          CloseJobStep.followUp
                                      ? 'Complete & Move to HISTORY'
                                      : 'Next',
                                  isLoading:
                                      controller.isUpdatingOccurrence.value ||
                                          controller.isUpdatingJobStatus.value,
                                  onPressed: () =>
                                      controller.onNext(repeatType),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
          },
        ),
      ),
    );
  }
}
