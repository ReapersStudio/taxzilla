import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/districts_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateDistrictCard extends GetView<DistrictsController> {
  const CreateDistrictCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateDistrict.tr
                : TrConstants.createDistrict.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.districtName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.districtName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          StatesDropdown(
            isRequired: true,
            dropdownState: controller.stateState.value,
            selectedValue: controller.selectedState?.value,
            onSelected: controller.onStateChange,
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            child: PrimaryButton(
              isLoading: controller.isCreatingDistrict.value,
              label: controller.isEdit.value
                  ? TrConstants.updateDistrict.tr
                  : TrConstants.createDistrict.tr,
              onPressed: controller.createOrUpdateDistrict,
            ),
          ),
        ],
      ),
    );
  }
}
