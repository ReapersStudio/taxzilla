import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateVerticalCard extends GetView<VerticalController> {
  const CreateVerticalCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateVertical.tr
                : TrConstants.createVertical.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.verticalName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.verticalName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          PrimaryButton(
            onPressed: controller.createOrUpdateVertical,
            isLoading: controller.isCreatingVertical.value,
            label: controller.isEdit.value
                ? TrConstants.updateVertical.tr
                : TrConstants.createVertical.tr,
            width: context.width,
          ),
        ],
      ),
    );
  }
}
