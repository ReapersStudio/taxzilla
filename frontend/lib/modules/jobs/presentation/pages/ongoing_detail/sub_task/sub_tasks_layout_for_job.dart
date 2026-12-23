import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/sub_task/sub_task_card_for_job.dart';

class SubTasksLayoutForJob extends GetView<OngoingTaskController> {
  const SubTasksLayoutForJob({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingSubTasks.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : controller.subTasks.isEmpty
              ? const Center(child: Text('No Sub-Tasks found'))
              : ListView.builder(
                  shrinkWrap: true,
                  itemCount: controller.subTasks.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return SubTaskCardForJob(
                      index: index,
                      job: controller.subTasks[index],
                    );
                  },
                ),
    );
  }
}
