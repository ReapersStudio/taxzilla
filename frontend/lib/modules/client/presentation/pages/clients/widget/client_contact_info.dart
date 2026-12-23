import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_other_info.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ClientContactInfo extends GetView<ClientController> {
  const ClientContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingClient.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Section(
                  title: TrConstants.contactInfo.tr,
                  isEditMode: controller.isEditContact.value,
                  isSaveEnabled: controller.isEditContact.value,
                  onPressedEdit: controller.editContact,
                  onPressedSave: controller.updateClientContactInfo,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabeledTextField(
                      labelName: TrConstants.email.tr,
                      fieldHintText: TrConstants.email.tr,
                      textFieldState: controller.emailState.value,
                      textInputAction: TextInputAction.next,
                      enabled: controller.isEditContact.value,
                    ),
                    16.vspace,
                    PhoneNumberTextField(
                      mobileNumberState: controller.mobileNumberState.value,
                      countryCodeState: controller.countryCodeState.value,
                      enabled: controller.isEditContact.value,
                      textInputAction: TextInputAction.next,
                      initialSelection: controller.countryCodeState.text,
                      onSelected: controller.onCountryCodeChange,
                    ),
                    16.vspace,
                    CustomSwitch(
                      value: controller.isPrimary.value,
                      onChangedValue: controller.isEditContact.value
                          ? controller.onChangeIsPrimary
                          : null,
                      labelText: TrConstants.isPrimary.tr,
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
                16.vspace,
                const ClientOtherInfo()
              ],
            ),
    );
  }
}
