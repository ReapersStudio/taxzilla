import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branch_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class BranchEditLayout extends GetView<BranchController> {
  const BranchEditLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingBranch.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionTitle(
                  title: TrConstants.basicInfo.tr,
                  trailing: IconButton(
                    onPressed: controller.editBranch,
                    icon: Icon(
                      controller.isEditMode.value
                          ? UIcons.regularRounded.cross
                          : UIcons.regularRounded.pencil,
                      size: 16,
                    ),
                  ),
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        LabeledTextField(
                          labelName: TrConstants.name.tr,
                          fieldHintText: TrConstants.name.tr,
                          textFieldState: controller.nameState.value,
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.next,
                        ),
                        16.vspace,
                        LabeledTextField(
                          labelName: TrConstants.description.tr,
                          fieldHintText: TrConstants.description.tr,
                          textFieldState: controller.descriptionState.value,
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.next,
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                SectionTitle(
                  title: TrConstants.contactNumber.tr,
                ),
                12.vspace,
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        PhoneNumberTextField(
                          mobileNumberState: controller.mobileNumberState.value,
                          countryCodeState: controller.countryCodeState.value,
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.next,
                          initialSelection: controller.countryCodeState.text,
                          onSelected: controller.onCountryCodeChange,
                        ),
                        CustomSwitch(
                          value: controller.isWhatsApp.value,
                          onChangedValue: controller.isEditMode.value
                              ? (bool value) {
                                  value = controller.isWhatsApp(
                                    !controller.isWhatsApp.value,
                                  );
                                }
                              : null,
                          labelText: TrConstants.isWhatsApp.tr,
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                SectionTitle(
                  title: TrConstants.address.tr,
                ),
                12.vspace,
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        LabeledTextField(
                          isRequired: true,
                          labelName: TrConstants.doorNo.tr,
                          enabled: controller.isEditMode.value,
                          fieldHintText: TrConstants.doorNo.tr,
                          textFieldState: controller.doorNoState.value,
                          textInputAction: TextInputAction.next,
                        ),
                        16.vspace,
                        LabeledTextField(
                          labelName: TrConstants.floorOrBuildingName.tr,
                          enabled: controller.isEditMode.value,
                          fieldHintText: TrConstants.floorOrBuildingName.tr,
                          textFieldState: controller.floorState.value,
                          textInputAction: TextInputAction.next,
                        ),
                        16.vspace,
                        LabeledTextField(
                          isRequired: true,
                          labelName: TrConstants.addressLine1.tr,
                          fieldHintText: TrConstants.addressLine1.tr,
                          textFieldState: controller.addressLine1State.value,
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.next,
                        ),
                        16.vspace,
                        LabeledTextField(
                          labelName: TrConstants.addressLine2.tr,
                          fieldHintText: TrConstants.addressLine2.tr,
                          textFieldState: controller.addressLine2State.value,
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.next,
                        ),
                        16.vspace,
                        CountriesDropdown(
                          dropdownState: controller.countryState.value,
                          selectedValue: controller.selectedCountry?.value,
                          enabled: controller.isEditMode.value,
                          onSelected: controller.onCountryChange,
                        ),
                        16.vspace,
                        StatesDropdown(
                          dropdownState: controller.stateState.value,
                          selectedValue: controller.selectedState?.value,
                          enabled: controller.isEditMode.value,
                          onSelected: controller.onStateChange,
                        ),
                        16.vspace,
                        DistrictsDropdown(
                          dropdownState: controller.districtState.value,
                          selectedValue: controller.selectedDistrict?.value,
                          enabled: controller.isEditMode.value,
                          onSelected: controller.onDistrictChange,
                        ),
                        16.vspace,
                        LabeledTextField(
                          labelName: TrConstants.pinCode.tr,
                          maxLength: 6,
                          keyboardType: TextInputType.number,
                          textFieldState: controller.pincodeState.value,
                          fieldHintText: TrConstants.pinCode.tr,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          enabled: controller.isEditMode.value,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (p0) => controller.updateBranch(),
                        ),
                      ],
                    ),
                  ),
                ),
                16.vspace,
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: controller.isEditMode.value
                        ? controller.updateBranch
                        : null,
                    isLoading: controller.isUpdatingBranch.value,
                    label: TrConstants.updateBranch.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
