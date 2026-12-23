import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateDocTypeCard extends GetView<DocTypesController> {
  const CreateDocTypeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDocTypes.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: controller.isEdit.value
                      ? TrConstants.updateDocType.tr
                      : TrConstants.createDocType.tr,
                ),
                16.vspace,
                Obx(
                  () => LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.docType.tr,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.docType.tr,
                    textFieldState: controller.nameState.value,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (p0) => controller.createOrUpdateDocType,
                  ),
                ),
                16.vspace,
                PrimaryButton(
                  onPressed: controller.createOrUpdateDocType,
                  isLoading: controller.isCreatingDocType.value,
                  label: controller.isEdit.value
                      ? TrConstants.update.tr
                      : TrConstants.create.tr,
                ),
              ],
            ),
    );
  }
}
