import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/widget/document_status_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/presentation/widget/dropdown_with_title.dart';
import 'package:taxzilla_app/modules/tasks/presentation/widget/job_status_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/presentation/widget/payment_status_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class StatusInfo extends GetView<OngoingTaskController> {
  const StatusInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: TrConstants.status.tr,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownWithTitle(
                  title: TrConstants.jobStatus.tr,
                  dropdown: JobStatusDropdown(
                    items: controller.jobStatusList,
                    onSelectJobStatus: controller.onSelectJobStatus,
                    selectedJobStatus: controller.selectedJobStatus?.value,
                  ),
                ),
                8.vspace,
                DropdownWithTitle(
                  title: 'Payment Status',
                  dropdown: PaymentStatusDropdown(
                    onSelectTaskPaymentStatus:
                        controller.onSelectJobPaymentStatus,
                    selectedPaymentStatus:
                        controller.selectedPaymentStatus?.value,
                  ),
                ),
                8.vspace,
                DropdownWithTitle(
                  title: 'Document Status',
                  dropdown: DocumentStatusDropdown(
                    onSelectTaskDocumentStatus:
                        controller.onSelectJobDocumentStatus,
                    selectedDocumentStatus:
                        controller.selectedDocumentStatus?.value,
                  ),
                ),
                const Divider(),
                8.vspace,
              ],
            ),
    );
  }
}
