import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/states_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateStateCard extends GetView<StatesController> {
  const CreateStateCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateState.tr
                : TrConstants.createState.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.stateName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.stateName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          CountriesDropdown(
            isRequired: true,
            dropdownState: controller.countryState.value,
            selectedValue: controller.selectedCountry?.value,
            onSelected: controller.onCountryChange,
          ),
          16.vspace,
          SizedBox(
            height: AppSizes.button,
            width: context.width,
            child: PrimaryButton(
              onPressed: controller.createOrUpdateState,
              isLoading: controller.isCreatingState.value,
              label: controller.isEdit.value
                  ? TrConstants.updateState.tr
                  : TrConstants.createState.tr,
            ),
          ),
        ],
      ),
    );
  }
}
