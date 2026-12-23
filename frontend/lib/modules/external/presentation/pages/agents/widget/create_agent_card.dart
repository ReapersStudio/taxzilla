import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/create_agent_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateAgentCard extends GetView<CreateAgentController> {
  final bool showBackButton;
  final bool showCloseButton;
  final bool isFromDialog;

  const CreateAgentCard({
    super.key,
    this.showBackButton = false,
    this.showCloseButton = false,
    this.isFromDialog = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createAgent.tr,
                  showBackButton: showBackButton,
                  showCloseButton: showCloseButton,
                ),
                16.vspace,
                if (isFromDialog) ...[
                  LabeledTextField(
                    isRequired: true,
                    labelName: isFromDialog
                        ? TrConstants.clientAgentName.tr
                        : TrConstants.agentName.tr,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.name.tr,
                    textFieldState: controller.nameState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                ],
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.agentName.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.name.tr,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.email.tr,
                  keyboardType: TextInputType.emailAddress,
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
                  initialSelection: controller.countryCodeState.text,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: controller.onChangeIsWhatsApp,
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: controller.createAgent,
                    isLoading: controller.isCreatingAgent.value,
                    label: TrConstants.createAgent.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
