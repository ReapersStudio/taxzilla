import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiry_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiry_detail/widgets/basic_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/notes.dart';
import 'package:ui_kit/layout/common/responsive_view.dart';

class EnquiryDetailPage extends GetView<EnquiryController> {
  const EnquiryDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        key: controller.scaffoldKey,
        body: GlassmorphicBody(
          child: controller.isFetchingEnquiry.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : ResponsiveView(
                  desktop: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 6,
                        child: SingleChildScrollView(
                          padding: 8.allPadding,
                          child: const EnquiryBasicDetails(),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: SingleChildScrollView(
                          padding: 16.allPadding,
                          child: Notes(
                            title: TrConstants.enquiryNotes.tr,
                            noteState: controller.noteState.value,
                            notes: controller.enquiry?.value.notes ?? [],
                            isAddingNote: controller.isSavingNote.value,
                            onAddNote: controller.saveNote,
                          ),
                        ),
                      ),
                    ],
                  ),
                  mobile: SingleChildScrollView(
                    padding: 16.allPadding,
                    child: Column(
                      children: [
                        const EnquiryBasicDetails(),
                        Padding(
                          padding: 16.verticalPadding,
                          child: Notes(
                            title: TrConstants.enquiryNotes.tr,
                            noteState: controller.noteState.value,
                            notes: controller.enquiry?.value.notes ?? [],
                            isAddingNote: controller.isSavingNote.value,
                            onAddNote: controller.saveNote,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
