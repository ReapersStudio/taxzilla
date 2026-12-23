import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class PrefixesCard extends GetView<ConfigsController> {
  const PrefixesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingConfigs.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              children: [
                SectionTitle(
                  title: 'Prefixes',
                ),
                16.vspace,
                ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: context.width,
                  ),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          16.vspace,
                          LabeledTextField(
                            fieldHintText: TrConstants.enquiriesPrefix.tr,
                            labelName: TrConstants.enquiriesPrefix.tr,
                            textFieldState:
                                controller.enquiriesPrefixState.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            fieldHintText: TrConstants.jobsPrefix.tr,
                            labelName: TrConstants.jobsPrefix.tr,
                            textFieldState: controller.jobsPrefixState.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            fieldHintText: TrConstants.tasksPrefix.tr,
                            labelName: TrConstants.tasksPrefix.tr,
                            textFieldState: controller.tasksPrefixState.value,
                          ),
                          16.vspace,
                          PrimaryButton.small(
                            label: TrConstants.update.tr,
                            isLoading: controller.isUpdatingPrefixes.value,
                            onPressed: controller.updatePrefixes,
                          ),
                          16.vspace,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
