import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/task_detail/widget/task_basic_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/notes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:ui_kit/ui_kit.dart';

class TaskDetailPage extends GetView<TaskController> {
  const TaskDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.taskDetailScaffoldKey,
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingTask.value
              ? const Center(child: CircularProgressIndicator.adaptive())
              : Padding(
                  padding: 8.allPadding,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const BackButton(),
                          Expanded(
                            child: SectionTitle(
                              title: controller.selectedTask?.value.taskId ??
                                  TrConstants.task.tr,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: ResponsiveView(
                          desktop: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Expanded(flex: 6, child: TaskBasicInfo()),
                              Expanded(
                                flex: 4,
                                child: SingleChildScrollView(
                                  child: Notes(
                                    title: TrConstants.taskNotes.tr,
                                    noteState: controller.noteState.value,
                                    isAddingNote: controller.isAddingNote.value,
                                    notes: controller.notes,
                                    onAddNote: controller.addNote,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          mobile: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [Expanded(child: TaskBasicInfo())],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
      endDrawer: const CustomDrawer(
        content: DocumentCard(),
      ),
      onEndDrawerChanged: controller.clear,
    );
  }
}
