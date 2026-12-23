import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/overview/widgets/quote_of_the_day.dart';
import 'package:taxzilla_app/modules/jobs/presentation/widgets/jobs_table.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/tasks/widgets/tasks_table.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:taxzilla_app/shared/presentation/widgets/verify_email_card.dart';

List<JobHeaderType> ongoingJobHeaders = [
  JobHeaderType.agent,
  JobHeaderType.assignedTo,
  JobHeaderType.client,
  JobHeaderType.createdAt,
  JobHeaderType.cro,
  JobHeaderType.dueDate,
  JobHeaderType.documentStatus,
  JobHeaderType.jobNo,
  JobHeaderType.paymentStatus,
  JobHeaderType.pro,
  JobHeaderType.service,
  JobHeaderType.status,
  JobHeaderType.vertical,
];

class EmployeeTasksOverview extends GetView<ProfileController> {
  const EmployeeTasksOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (controller.cognitoUser?.value.emailVerified == false) ...[
          VerifyEmailCard(onVerify: controller.sendVerificationCodeToEmail),
          16.vspace,
        ],
        Row(
          children: [
            Text(
              DateTime.now().toHourlyGreeting,
              style: Get.textTheme.titleLarge,
            ),
            Obx(
              () => Text(
                controller.isFetchingUser.value
                    ? ''
                    : ' ${controller.cognitoUser?.value.name ?? ''},',
                style: Get.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Get.theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        16.vspace,
        const QuoteOfTheDay(),
        16.vspace,
        SectionTitle(
          title: TrConstants.ongoingJob.tr,
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: JobsTable(
            showHeader: false,
            headers: ongoingJobHeaders,
          ),
        ),
        SectionTitle(
          title: TrConstants.tasks.tr,
        ),
        const Padding(
          padding: EdgeInsets.all(12),
          child: TasksTable(showHeader: false),
        ),
        8.vspace,
      ],
    );
  }
}
