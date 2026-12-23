import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing_detail/widgets/ongoing_task_basic_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/notes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:ui_kit/ui_kit.dart';

class OngoingTaskDetailPage extends GetView<OngoingTaskController> {
  const OngoingTaskDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.taskDetailScaffoldKey,
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingJob.value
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
                              title: controller.selectedJob?.value.jobId ??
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
                              const Expanded(
                                  flex: 6, child: OngoingTaskBasicInfo()),
                              Expanded(
                                flex: 4,
                                child: SingleChildScrollView(
                                  child: Notes(
                                    title: TrConstants.notes.tr,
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
                            children: [Expanded(child: OngoingTaskBasicInfo())],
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
    );
  }
}
