import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/create_task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/create_task/widget/basic_detail_layout.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/create_task/widget/task_process_layout.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:ui_kit/layout/common/responsive_view.dart';

class CreateTaskPage extends GetView<CreateTaskController> {
  const CreateTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => SingleChildScrollView(
          padding: 8.allPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DetailPageAppBar(
                title: TrConstants.createTask.tr,
              ),
              16.vspace,
              ResponsiveView(
                desktop: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Expanded(
                      child: BasicTaskDetailLayout(),
                    ),
                    8.hspace,
                    const Expanded(
                      child: TaskProcessLayout(),
                    ),
                  ],
                ),
                mobile: Column(
                  children: [
                    const BasicTaskDetailLayout(),
                    16.vspace,
                    const TaskProcessLayout(),
                  ],
                ),
              ),
              16.vspace,
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: AppSizes.button,
                      width: context.width,
                      child: PrimaryButton(
                        onPressed: controller.createTask,
                        isLoading: controller.isCreatingTask.value,
                        label: TrConstants.createTask.tr,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
