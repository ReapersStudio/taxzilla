import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/task_detail/sub_task/sub_task_card.dart';

class SubTasksLayout extends GetView<TaskController> {
  const SubTasksLayout({super.key});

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
                    return SubTaskCard(
                      index: index,
                      task: controller.subTasks[index],
                    );
                  },
                ),
    );
  }
}
