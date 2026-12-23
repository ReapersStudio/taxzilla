import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AccountContactInfoPage extends GetView<AccountController> {
  const AccountContactInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAccount.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: TrConstants.contactInfo.tr,
              isEditMode: controller.isEditMode.value,
              onPressedEdit: controller.editAccount,
              isSaveEnabled: true,
              onPressedSave: controller.updateAccount,
              children: [
                  LabeledTextField(
                    labelName: TrConstants.email.tr,
                    fieldHintText: TrConstants.enterTheEmail.tr,
                    keyboardType: TextInputType.emailAddress,
                    textFieldState: controller.primaryEmailState.value,
                    textInputAction: TextInputAction.next,
                    enabled: controller.isEditMode.value,
                  ),
                  16.vspace,
                  PhoneNumberTextField(
                    hintText: TrConstants.enterThePhoneNumber.tr,
                    mobileNumberState: controller.mobileNumberState.value,
                    countryCodeState: controller.countryCodeState.value,
                    enabled: controller.isEditMode.value,
                    textInputAction: TextInputAction.next,
                    initialSelection: controller.countryCodeState.text,
                    onSelected: controller.onCountryCodeChange,
                  ),
                  16.vspace,
                  CustomSwitch(
                    value: controller.isPrimary.value,
                    onChangedValue: controller.isEditMode.value
                        ? controller.onChangeIsPrimary
                        : null,
                    labelText: TrConstants.isPrimary.tr,
                  ),
                  16.vspace,
                  CustomSwitch(
                    value: controller.isWhatsApp.value,
                    onChangedValue: controller.isEditMode.value
                        ? controller.onChangeIsWhatsApp
                        : null,
                    labelText: TrConstants.isWhatsApp.tr,
                  ),
                ]),
    );
  }
}
