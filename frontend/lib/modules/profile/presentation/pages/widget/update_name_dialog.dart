import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class UpdateNameDialog extends GetView<ProfileController> {
  const UpdateNameDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Edit Name',
              style: context.theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              onPressed: Get.back,
              icon: Icon(
                UIcons.regularRounded.cross,
                size: 16,
              ),
            ),
          ],
        ),
        content: Card(
          child: Padding(
            padding: 12.allPadding,
            child: LabeledTextField(
              labelName: TrConstants.name.tr,
              keyboardType: TextInputType.name,
              fieldHintText: TrConstants.nameHint.tr,
              textFieldState: controller.nameState.value,
              textInputAction: TextInputAction.next,
            ),
          ),
        ),
        actions: [
          SizedBox(
            height: AppSizes.smallButton,
            child: SecondaryButton(
                label: TrConstants.cancel.tr, onPressed: Get.back),
          ),
          PrimaryButton.small(
            onPressed: controller.updateName,
            isLoading: controller.isUpdatingName.value,
            label: TrConstants.update.tr,
          ),
        ],
      ),
    );
  }
}
