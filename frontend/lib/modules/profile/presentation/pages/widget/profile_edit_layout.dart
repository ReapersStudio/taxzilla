import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';
import 'package:ui_kit/ui_kit.dart';

class ProfileEditLayout extends GetView<ProfileController> {
  const ProfileEditLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveView(
      desktop: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(child: ProfileBasicInfoEditLayout()),
          24.hspace,
          const Expanded(child: ProfileAddressEditLayout()),
        ],
      ),
      mobile: Column(
        children: [
          const ProfileBasicInfoEditLayout(),
          24.vspace,
          const ProfileAddressEditLayout(),
        ],
      ),
    );
  }
}

class ProfileBasicInfoEditLayout extends GetView<ProfileController> {
  const ProfileBasicInfoEditLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.basicInfo.tr,
        children: [
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.name.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.nameHint.tr,
            textFieldState: controller.nameState.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledDropdown(
            isRequired: true,
            dropDownState: controller.genderState.value,
            hint: TrConstants.gender.tr,
            selectedValue: controller.genderState.text.isEmpty
                ? null
                : LabeledDropdownValue(
                    id: controller.genderState.text,
                    name: controller.genderState.text,
                  ),
            items: Gender.values
                .map(
                  (e) => LabeledDropdownValue(
                    id: e.name,
                    name: e.name,
                  ),
                )
                .toList(),
            onSelected: controller.onSelectGender,
          ),
          16.vspace,
          LabeledTextField(
            readOnly: true,
            labelName: TrConstants.dateOfBirth.tr,
            fieldHintText: TrConstants.dateOfBirth.tr,
            textFieldState: controller.dobState.value,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onTap: controller.selectDOB,
          ),
          16.vspace,
        ],
      ),
    );
  }
}

class ProfileAddressEditLayout extends GetView<ProfileController> {
  const ProfileAddressEditLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.addressInfo.tr,
        children: [
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.doorNo.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.doorNo.tr,
            textFieldState: controller.doorNoState.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.floorOrBuildingName.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.floorOrBuildingName.tr,
            textFieldState: controller.floorState.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.addressLine1.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.addressLine1.tr,
            textFieldState: controller.addressLine1State.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.addressLine2.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.addressLine2.tr,
            textFieldState: controller.addressLine2State.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.landMark.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.landMark.tr,
            textFieldState: controller.landmarkState.value,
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
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.pinCode.tr,
            textFieldState: controller.pincodeState.value,
            textInputAction: TextInputAction.next,
          ),
        ],
      ),
    );
  }
}
