import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateDesignationCard extends GetView<DesignationsController> {
  const CreateDesignationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateDesignation.tr
                : TrConstants.createDesignation.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.designation.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.designation.tr,
            textFieldState: controller.nameState.value,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (p0) => controller.createOrUpdateDesignation(),
          ),
          16.vspace,
          PrimaryButton(
            isLoading: controller.isCreatingDesignation.value,
            label: controller.isEdit.value
                ? TrConstants.updateDesignation.tr
                : TrConstants.createDesignation.tr,
            onPressed: controller.createOrUpdateDesignation,
            width: context.width,
          ),
        ],
      ),
    );
  }
}
