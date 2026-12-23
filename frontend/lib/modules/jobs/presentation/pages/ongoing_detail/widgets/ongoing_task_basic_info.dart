import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/compliants_layout.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/cancel_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/contributors_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/documents_of_ongoing_task.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/job_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/next_occurrence_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/other_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/status_info.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/tasks/presentation/widget/document_status_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/notes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class OngoingTaskBasicInfo extends GetView<OngoingTaskController> {
  const OngoingTaskBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const CircularProgressIndicator.adaptive()
          : controller.selectedJob == null
              ? const NoContentMessage(title: 'Job Info Not Found.')
              : SizedBox(
                  height: context.height,
                  width: context.width,
                  child: SingleChildScrollView(
                    padding: 16.allPadding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        JobInfo(job: controller.selectedJob?.value),
                        16.vspace,
                        const OtherInfo(),
                        16.vspace,
                        const ContributorsInfo(),
                        16.vspace,
                        const StatusInfo(),
                        16.vspace,
                        SectionTitle(
                          title: TrConstants.documents.tr,
                          trailing: Row(
                            children: [
                              DocumentStatusDropdown(
                                onSelectTaskDocumentStatus:
                                    controller.onSelectJobDocumentStatus,
                                selectedDocumentStatus:
                                    controller.selectedDocumentStatus?.value,
                              ),
                              16.hspace,
                              PrimaryButton.small(
                                label: TrConstants.upload.tr,
                                onPressed: controller.onUploadDocument,
                                isLoading: controller.isUploadingDocument.value,
                              ),
                            ],
                          ),
                        ),
                        8.vspace,
                        const DocumentsOfOngoingTask(),
                        16.vspace,
                        // SectionTitle(
                        //   title: TrConstants.subTasks.tr,
                        //   trailing: IconButton(
                        //     onPressed: controller.addSubTask,
                        //     icon: Icon(UIcons.regularRounded.plus),
                        //     iconSize: 16,
                        //   ),
                        // ),
                        // 8.vspace,
                        // const CreateSubTaskLayoutForJob(),
                        // const SubTasksLayoutForJob(),
                        // 16.vspace,
                        NextOccurrenceInfo(
                          repeatType: controller
                                  .selectedJob!.value.repeatType.toRepeatType ??
                              RepeatType.once,
                          job: controller.selectedJob!.value,
                          isFetching: controller.isFetchingJob.value,
                          nextOccurrenceDateState:
                              controller.nextOccurrenceDateState.value,
                          nextOccurrenceDueDateState:
                              controller.nextOccurrenceDueDateState.value,
                          onSelectNextOccurrenceDate:
                              controller.onSelectNextOccurrenceAt,
                          onSelectNextOccurrenceDueDate:
                              controller.onSelectNextOccurrenceDueAt,
                          onchangeCanRecur: controller.updateCanRecur,
                        ),
                        16.vspace,
                        CompliantJobsLayout(
                          errorMessage: '',
                          isDeletingCompliantJobId:
                              controller.deleteCompliantJobId.value,
                          showEditLayout: controller.isAddCompliantJob.value ||
                              controller.isEditCompliantJob.value,
                          compliantJobTextField:
                              controller.compliantJobTextField.value,
                          onCancelAddOrUpdate: controller.onCancelAddOrUpdate,
                          isFetching: controller.isFetchingCompliantJobs.value,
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
                          onCreateCompliantJob: controller.onCreateCompliantJob,
                          onDeleteCompliantJob: controller.onDeleteCompliantJob,
                          onEditCompliantJob: controller.onEditCompliantJob,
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
                          onSelectService: controller.onSelectCompliantService,
                          onSelectVertical: controller.onSelectVertical,
                          width: Get.size.width,
                        ),
                        16.vspace,
                        if (controller.selectedJob?.value.cancelInfo !=
                            null) ...[
                          CancelInfoCard(
                            cancelInfo:
                                controller.selectedJob!.value.cancelInfo!,
                          ),
                          16.vspace
                        ],
                        if (context.isMobile)
                          SingleChildScrollView(
                            child: Notes(
                              title: TrConstants.taskNotes.tr,
                              noteState: controller.noteState.value,
                              isAddingNote: controller.isAddingNote.value,
                              notes: controller.notes,
                              onAddNote: controller.addNote,
                            ),
                          )
                      ],
                    ),
                  ),
                ),
    );
  }
}
