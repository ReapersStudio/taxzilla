import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/widgets/doc_types_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/required_docs_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class RequiredDocEditLayout extends GetView<RequiredDocsController> {
  const RequiredDocEditLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Dialog(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: context.height / 1.8,
            maxWidth: context.width / 3,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ActionDrawerHeader(
                  title: controller.isEdit.value
                      ? TrConstants.updateRequiredDoc.tr
                      : TrConstants.addRequiredDoc.tr,
                ),
                16.vspace,
                DocTypesLabeledDropdown(
                  enabled: !controller.isInitializing.value,
                  labelName: TrConstants.docType.tr,
                  hint: TrConstants.docType.tr,
                  dropdownState: controller.docTypeState.value,
                  selectedValue: controller.selectedDocType?.value,
                  isRequired: true,
                  onSelected: controller.onSelectDocType,
                ),
                16.vspace,
                LabeledTextField(
                  enabled: !controller.isInitializing.value,
                  labelName: TrConstants.note.tr,
                  fieldHintText: TrConstants.note.tr,
                  textFieldState: controller.noteState.value,
                ),
                16.vspace,
                CustomSwitch(
                  labelText: TrConstants.isMandatory.tr,
                  value: controller.isMandatory.value,
                  onChangedValue: controller.onChangedMandatory,
                ),
                16.vspace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SecondaryButton.small(
                      onPressed: controller.onClear,
                      label: TrConstants.cancel.tr,
                    ),
                    16.hspace,
                    PrimaryButton.small(
                      label: controller.isEdit.value
                          ? TrConstants.update.tr
                          : TrConstants.add.tr,
                      onPressed: controller.addOrUpdateRequiredDoc,
                      isLoading: controller.isAddOrUpdateRequiredDoc.value,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
