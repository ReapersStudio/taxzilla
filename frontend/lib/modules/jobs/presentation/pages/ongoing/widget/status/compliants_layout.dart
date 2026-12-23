import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/data/model/compliant_job_textfield.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/edit_compliant_layout.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';

class CompliantJobsLayout extends StatelessWidget {
  final bool isFetching;
  final double? width;
  final double? height;
  final CompliantJobTextField compliantJobTextField;
  final List<CompliantJobInfo> compliantJobs;
  final Function() onAddCompliantJob;
  final String errorMessage;
  final bool isCreatingCompliantJob;
  final Function() onCreateCompliantJob;
  final bool showCreateJob;
  final Function(CompliantJobInfo) onEditCompliantJob;
  final bool isUpdatingCompliantJob;
  final Function() onAddOrUpdateCompliantJob;
  final bool isDeletingCompliantJob;
  final String isDeletingCompliantJobId;
  final Function(CompliantJobInfo) onDeleteCompliantJob;

  final Function(FilterUserData?) onSelectAgent;
  final Function() onClearAgent;
  final Function(FilterUserData?) onSelectAccount;
  final Function() onClearAccount;
  final Function(Vertical?) onSelectVertical;
  final Function() onClearVertical;
  final Function(Service?) onSelectService;
  final Function() onClearService;
  final Function() onSelectJobStartDate;
  final Function() onSelectJobDueDate;
  final Function() onCancelAddOrUpdate;

  final bool showEditLayout;

  const CompliantJobsLayout({
    super.key,
    required this.errorMessage,
    required this.isFetching,
    required this.compliantJobs,
    required this.compliantJobTextField,
    required this.onAddCompliantJob,
    required this.isCreatingCompliantJob,
    required this.isDeletingCompliantJob,
    required this.isDeletingCompliantJobId,
    required this.isUpdatingCompliantJob,
    required this.onAddOrUpdateCompliantJob,
    required this.onCreateCompliantJob,
    required this.onDeleteCompliantJob,
    required this.onEditCompliantJob,
    required this.showCreateJob,
    required this.onClearAccount,
    required this.onClearAgent,
    required this.onClearService,
    required this.onClearVertical,
    required this.onSelectAccount,
    required this.onSelectAgent,
    required this.onSelectJobDueDate,
    required this.onSelectJobStartDate,
    required this.onSelectService,
    required this.onSelectVertical,
    required this.onCancelAddOrUpdate,
    required this.showEditLayout,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return isFetching
        ? const Center(child: CircularProgressIndicator())
        : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Compliant Jobs',
                    style: Get.textTheme.titleMedium,
                  ),
                  if (!showCreateJob && !showEditLayout)
                    PrimaryButton.small(
                      label: 'Add Compliant Job',
                      onPressed: onAddCompliantJob,
                    ),
                ],
              ),
              8.vspace,
              if (errorMessage.isNotEmpty) ...[
                Text(
                  errorMessage,
                  style: Get.textTheme.labelMedium?.copyWith(color: Colors.red),
                ),
                12.vspace,
              ],
              if (showCreateJob) ...[
                PrimaryButton.small(
                  label: 'Create Compliant Job',
                  isLoading: isCreatingCompliantJob,
                  onPressed: onCreateCompliantJob,
                ),
                12.vspace,
              ] else ...[
                showEditLayout
                    ? EditCompliantLayout(
                        compliantJobTextField: compliantJobTextField,
                        isFetching: isFetching,
                        onClearAccount: onClearAccount,
                        onClearAgent: onClearAgent,
                        onClearService: onClearService,
                        onClearVertical: onClearVertical,
                        onSelectAccount: onSelectAccount,
                        onSelectAgent: onSelectAgent,
                        onSelectJobDueDate: onSelectJobDueDate,
                        onSelectJobStartDate: onSelectJobStartDate,
                        onSelectService: onSelectService,
                        onSelectVertical: onSelectVertical,
                        isAddOrUpdating:
                            isUpdatingCompliantJob || isCreatingCompliantJob,
                        onAddOrUpdate: onAddOrUpdateCompliantJob,
                        onCancel: onCancelAddOrUpdate,
                      )
                    : compliantJobs.isEmpty
                        ? const Text('No Compliant Jobs found')
                        : SizedBox(
                            height: height,
                            width: width ?? 600,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: compliantJobs.length,
                              itemBuilder: (context, index) {
                                CompliantJobInfo compliantJobInfo =
                                    compliantJobs[index];

                                return Card(
                                  child: Padding(
                                    padding: 8.allPadding,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      spacing: 8,
                                      children: [
                                        Row(
                                          spacing: 8,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Expanded(
                                              child: LabeledText(
                                                label: TrConstants.account.tr,
                                                text: compliantJobInfo
                                                        .account?.name ??
                                                    '',
                                              ),
                                            ),
                                            Expanded(
                                              child: LabeledText(
                                                label: TrConstants.service.tr,
                                                text: compliantJobInfo
                                                        .service?.name ??
                                                    '',
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          spacing: 8,
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (compliantJobInfo.serviceFor !=
                                                null)
                                              Expanded(
                                                child: LabeledText(
                                                  label:
                                                      TrConstants.serviceFor.tr,
                                                  text: compliantJobInfo
                                                      .serviceFor,
                                                ),
                                              ),
                                            if (compliantJobInfo
                                                    .serviceRemark !=
                                                null)
                                              Expanded(
                                                child: LabeledText(
                                                  label: TrConstants
                                                      .serviceRemark.tr,
                                                  text: compliantJobInfo
                                                      .serviceRemark,
                                                ),
                                              ),
                                          ],
                                        ),
                                        Row(
                                          spacing: 4,
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: LabeledText(
                                                label:
                                                    'Compliant Job Start Date',
                                                text: compliantJobInfo.startAt
                                                    .toDDMMMYYYYWithSpace,
                                              ),
                                            ),
                                            Expanded(
                                              child: LabeledText(
                                                label: 'Compliant Job Due Date',
                                                text: compliantJobInfo
                                                    .dueAt.toDDMMMYYYYWithSpace,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          spacing: 4,
                                          children: [
                                            SecondaryButton.small(
                                              label: 'Delete',
                                              isLoading:
                                                  isDeletingCompliantJobId ==
                                                          compliantJobs[index]
                                                              .id &&
                                                      isDeletingCompliantJob,
                                              onPressed: () =>
                                                  onDeleteCompliantJob(
                                                      compliantJobs[index]),
                                            ),
                                            PrimaryButton.small(
                                              label: 'Edit',
                                              onPressed: () =>
                                                  onEditCompliantJob(
                                                      compliantJobs[index]),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                12.vspace,
              ],
            ],
          );
  }
}
