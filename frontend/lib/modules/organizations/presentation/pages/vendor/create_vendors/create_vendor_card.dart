import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/create_vendors/vendor_type_drop_down.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateVendorCard extends GetView<VendorsController> {
  final bool showBackButton;
  final bool showCloseButton;
  final bool isFromDialog;

  const CreateVendorCard({
    super.key,
    this.showBackButton = false,
    this.showCloseButton = false,
    this.isFromDialog = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVendors.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createVendor.tr,
                  showBackButton: showBackButton,
                  showCloseButton: showCloseButton,
                ),
                16.vspace,
                if (isFromDialog) ...[
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.clientVendorName.tr,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.name.tr,
                    textFieldState: controller.nameState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                ],
                if (!isFromDialog) ...[
                  LabeledTextField(
                    labelName: TrConstants.vendorName.tr,
                    isRequired: true,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.vendorNameHint.tr,
                    textFieldState: controller.nameState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                ],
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
                  initialSelection:
                      controller.countryCodeState.value.controller.text,
                ),
                16.vspace,
                VendorTypeDropDown(
                  selectedValues: controller.selectedVendorTypes,
                  onSelected: controller.onSelectVendorType,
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
                    onPressed: controller.createVendor,
                    isLoading: controller.isCreatingVendor.value,
                    label: TrConstants.createVendor.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
