import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agent_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AgentsContactInfo extends GetView<AgentController> {
  const AgentsContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAgent.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.contactInfo.tr,
              isEditMode: controller.isEditContact.value,
              onPressedEdit: controller.editContact,
              onPressedSave: controller.updateContactInfo,
              isLoading: controller.isUpdatingContactInfo.value,
              isSaveEnabled: controller.isEditContact.value,
              children: [
                LabeledTextField(
                  labelName: TrConstants.email.tr,
                  keyboardType: TextInputType.emailAddress,
                  fieldHintText: TrConstants.email.tr,
                  textFieldState: controller.emailState.value,
                  enabled: controller.isEditContact.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                PhoneNumberTextField(
                  isRequired: controller.isEditContact.value,
                  mobileNumberState: controller.mobileNumberState.value,
                  countryCodeState: controller.countryCodeState.value,
                  enabled: controller.isEditContact.value,
                  onSelected: controller.onCountryCodeChange,
                  textInputAction: TextInputAction.next,
                  initialSelection: controller.countryCodeState.text,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: controller.isEditContact.value
                      ? controller.onChangeIsWhatsApp
                      : null,
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
              ],
            ),
    );
  }
}
