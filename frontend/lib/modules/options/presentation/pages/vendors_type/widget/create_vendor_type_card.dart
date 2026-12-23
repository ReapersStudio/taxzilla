import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateVendorTypeCard extends GetView<VendorTypesController> {
  const CreateVendorTypeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateVendorType.tr
                : TrConstants.createVendorType.tr,
          ),
          16.vspace,
          Obx(
            () => LabeledTextField(
              isRequired: true,
              labelName: TrConstants.vendorType.tr,
              keyboardType: TextInputType.name,
              fieldHintText: TrConstants.vendorType.tr,
              textFieldState: controller.nameState.value,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (p0) => controller.createOrUpdateVendorType,
            ),
          ),
          16.vspace,
          PrimaryButton(
            onPressed: controller.createOrUpdateVendorType,
            isLoading: controller.isCreatingVendorType.value,
            label: controller.isEdit.value
                ? TrConstants.updateVendorType.tr
                : TrConstants.createVendorType.tr,
          ),
        ],
      ),
    );
  }
}
