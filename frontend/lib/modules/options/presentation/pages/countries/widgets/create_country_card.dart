import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateCountryCard extends GetView<CountriesController> {
  const CreateCountryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateCountry.tr
                : TrConstants.createCountry.tr,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.countryName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.countryName.tr,
            textFieldState: controller.nameState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.shortName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.shortName.tr,
            textFieldState: controller.shortNameState.value,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.countryCode.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.countryCode.tr,
            textFieldState: controller.codeState.value,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (p0) => controller.createOrUpdateCountry(),
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            child: PrimaryButton(
              onPressed: controller.createOrUpdateCountry,
              isLoading: controller.isCreatingCountry.value,
              label: controller.isEdit.value
                  ? TrConstants.updateCountry.tr
                  : TrConstants.createCountry.tr,
            ),
          ),
        ],
      ),
    );
  }
}
