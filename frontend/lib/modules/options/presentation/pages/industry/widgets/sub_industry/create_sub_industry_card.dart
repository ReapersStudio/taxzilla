import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industry_detail_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateSubIndustryCard extends GetView<IndustryDetailController> {
  const CreateSubIndustryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateSubIndustry.tr
                : TrConstants.createSubIndustry.tr,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.subIndustryName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.subIndustryName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            child: PrimaryButton(
              onPressed: controller.createOrUpdateSubIndustry,
              isLoading: controller.isCreatingSubIndustry.value,
              label: controller.isEdit.value
                  ? TrConstants.updateSubIndustry.tr
                  : TrConstants.createSubIndustry.tr,
            ),
          ),
        ],
      ),
    );
  }
}
