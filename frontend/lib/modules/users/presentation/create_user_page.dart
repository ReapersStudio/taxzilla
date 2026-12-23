import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/dropdown/users_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/users/presentation/controllers/create_user_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateUserPage extends StatelessWidget {
  const CreateUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: 16.allPadding,
          child: const CreateUserLayout(),
        ),
      ),
    );
  }
}

class CreateUserDialog extends StatelessWidget {
  const CreateUserDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: const CreateUserLayout(),
        ),
      ),
    );
  }
}

class CreateUserLayout extends GetView<CreateUserController> {
  const CreateUserLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createUser.tr,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.name.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.nameHint.tr,
                  isRequired: true,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.email.tr,
                  fieldHintText: TrConstants.email.tr,
                  textFieldState: controller.emailState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                PhoneNumberTextField(
                  isRequired: true,
                  mobileNumberState: controller.mobileNumberState.value,
                  countryCodeState: controller.countryCodeState.value,
                  onSelected: controller.onCountryCodeChange,
                  textInputAction: TextInputAction.next,
                  initialSelection:
                      controller.countryCodeState.value.controller.text,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isPrimary.value,
                  onChangedValue: controller.onChangeIsPrimary,
                  labelText: TrConstants.isPrimary.tr,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: controller.onChangeIsWhatsApp,
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
                UsersLabeledDropdown(
                  labelName: TrConstants.referredBy.tr,
                  hint: TrConstants.referredBy.tr,
                  dropdownState: controller.referredByState.value,
                  onSelected: controller.onSelectReferredBy,
                  selectedValue: controller.referredBy?.value,
                  onClear: controller.clearReferredBy,
                ),
                16.vspace,
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: controller.createUser,
                    isLoading: controller.isCreatingUser.value,
                    label: TrConstants.createUser.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
