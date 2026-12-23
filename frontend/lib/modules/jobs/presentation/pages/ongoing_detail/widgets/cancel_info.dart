import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/cancel_job_info.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class CancelInfoCard extends GetView<OngoingTaskController> {
  final CancelJobInfo cancelInfo;

  const CancelInfoCard({
    super.key,
    required this.cancelInfo,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: 'Cancel Info',
              children: [
                LabeledText(
                  label: TrConstants.cancelledReason.tr,
                  text: cancelInfo.reason ?? '',
                ),
                16.vspace,
              ],
            ),
    );
  }
}
