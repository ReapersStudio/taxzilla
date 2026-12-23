import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/priority.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/name_with_pic.dart';

class TaskCard extends StatelessWidget {
  final Job job;
  const TaskCard({
    super.key,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: 8.allPadding,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  job.name ?? '',
                  style: Get.theme.textTheme.titleMedium,
                ),
              ),
            ),
            Expanded(
              flex: 6,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  LabeledText(
                    label: 'Due at:',
                    text: job.dueAt.toDDMMMYYYY,
                  ),
                  16.hspace,
                  LabeledText(
                    label: 'Status:',
                    text: job.status ?? '',
                  ),
                  16.hspace,
                  LabeledText(
                    label: TrConstants.priority.tr,
                    text: job.priority.toPriority()?.name ?? '',
                  ),
                  16.hspace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        TrConstants.assignedTo.tr,
                        style: Get.textTheme.labelLarge,
                      ),
                      4.vspace,
                      NameWithPicture(
                        profilePicture: job.assignedTo.isNotNullOrEmpty()
                            ? job.assignedTo![0].profilePicture
                            : null,
                        name: job.assignedTo.isNotNullOrEmpty()
                            ? job.assignedTo![0].name
                            : null,
                      ),
                    ],
                  ),
                  8.hspace,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
