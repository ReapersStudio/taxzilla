import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateBranchCard extends GetView<BranchesController> {
  const CreateBranchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 12.allPadding,
      child: Obx(
        () => controller.isFetchingBranches.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ActionDrawerHeader(
                    title: TrConstants.createBranch.tr,
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.name.tr,
                    keyboardType: TextInputType.name,
                    textFieldState: controller.nameState.value,
                    fieldHintText: TrConstants.name.tr,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.description.tr,
                    keyboardType: TextInputType.name,
                    textFieldState: controller.descriptionState.value,
                    fieldHintText: TrConstants.description.tr,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.email.tr,
                    keyboardType: TextInputType.emailAddress,
                    textFieldState: controller.emailState.value,
                    fieldHintText: TrConstants.email.tr,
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
                    onChangedValue: (bool value) {
                      value = controller.isWhatsApp(
                        !controller.isWhatsApp.value,
                      );
                    },
                    labelText: 'is Whatsapp',
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.doorNo.tr,
                    fieldHintText: TrConstants.doorNo.tr,
                    textFieldState: controller.doorNoState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    labelName: TrConstants.floorOrBuildingName.tr,
                    fieldHintText: TrConstants.floorOrBuildingName.tr,
                    textFieldState: controller.floorState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.addressLine1.tr,
                    keyboardType: TextInputType.text,
                    textFieldState: controller.addressLine1State.value,
                    fieldHintText: TrConstants.addressLine1.tr,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    labelName: TrConstants.addressLine2.tr,
                    keyboardType: TextInputType.text,
                    textFieldState: controller.addressLine2State.value,
                    fieldHintText: TrConstants.addressLine2.tr,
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
                  StatesDropdown(
                    isRequired: true,
                    dropdownState: controller.stateState.value,
                    selectedValue: controller.selectedState?.value,
                    onSelected: controller.onStateChange,
                  ),
                  16.vspace,
                  DistrictsDropdown(
                    isRequired: true,
                    dropdownState: controller.districtState.value,
                    selectedValue: controller.selectedDistrict?.value,
                    onSelected: controller.onDistrictChange,
                  ),
                  16.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: TrConstants.pinCode.tr,
                    maxLength: 6,
                    keyboardType: TextInputType.number,
                    textFieldState: controller.pincodeState.value,
                    fieldHintText: TrConstants.pinCode.tr,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (p0) => controller.createBranch(),
                  ),
                  16.vspace,
                  SizedBox(
                    width: context.width,
                    child: PrimaryButton(
                      onPressed: controller.createBranch,
                      isLoading: controller.isCreatingBranch.value,
                      label: TrConstants.createBranch.tr,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
