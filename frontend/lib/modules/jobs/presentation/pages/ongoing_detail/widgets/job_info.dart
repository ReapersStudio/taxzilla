import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/agent_filter_type.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/presentation/widgets/labeled_user.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';
import 'package:uicons/uicons.dart';

class JobInfo extends GetView<OngoingTaskController> {
  final Job? job;

  const JobInfo({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: 'Job Info',
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: controller.isEditName.value
                          ? LabeledTextField(
                              fieldHintText: TrConstants.name.tr,
                              textFieldState: controller.nameState.value,
                              showLabelName: false,
                            )
                          : Text(
                              controller.selectedJob?.value.name ?? '',
                              style: Get.theme.textTheme.titleMedium,
                            ),
                    ),
                    16.hspace,
                    if (controller.isEditName.value)
                      IconButton(
                        onPressed: controller.updateName,
                        icon: Icon(
                          UIcons.regularRounded.disk,
                        ),
                        iconSize: 16,
                      ),
                    8.hspace,
                    IconButton(
                      onPressed: controller.onEditName,
                      icon: Icon(
                        controller.isEditName.value
                            ? UIcons.regularRounded.cross
                            : UIcons.regularRounded.edit,
                      ),
                      iconSize: 16,
                    ),
                  ],
                ),
                16.vspace,
                if (controller.selectedJob?.value.service != null) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller.selectedJob?.value.service!.vertical !=
                          null) ...[
                        LabeledText(
                          label: TrConstants.vertical.tr,
                          text: controller
                                  .selectedJob!.value.service!.vertical!.name ??
                              '',
                        ),
                        16.hspace,
                      ],
                      if (controller.selectedJob?.value.service != null) ...[
                        LabeledText(
                          label: TrConstants.service.tr,
                          text:
                              controller.selectedJob!.value.service?.name ?? '',
                        ),
                        16.hspace,
                      ],
                    ],
                  ),
                  16.vspace,
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabeledText(
                      label: TrConstants.account.tr,
                      text: job?.account?.name,
                    ),
                    16.hspace,
                    if (job?.account?.managedBy != null) ...[
                      LabeledText(
                        label: 'Managed By',
                        text:
                            job?.account?.managedBy?.toAgentFilterType?.name ??
                                '',
                      ),
                      16.hspace,
                    ],
                    if (job?.account?.managedBy?.toAgentFilterType ==
                        AgentFilterType.agent) ...[
                      LabeledUser(
                        userType: UserType.agent,
                        label: TrConstants.agent.tr,
                        name: job?.agent?.name.fullName ?? '',
                        profile: job?.agent?.profilePicture,
                      ),
                      16.hspace,
                    ],
                  ],
                ),
                16.vspace,
              ],
            ),
    );
  }
}
