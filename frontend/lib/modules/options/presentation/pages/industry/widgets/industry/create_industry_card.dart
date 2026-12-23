import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateIndustryCard extends GetView<IndustriesController> {
  const CreateIndustryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateIndustry.tr
                : TrConstants.createIndustry.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.industryName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.industryName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            child: PrimaryButton(
              onPressed: controller.createOrUpdateIndustry,
              isLoading: controller.isCreatingIndustry.value,
              label: controller.isEdit.value
                  ? TrConstants.updateIndustry.tr
                  : TrConstants.createIndustry.tr,
            ),
          ),
        ],
      ),
    );
  }
}
