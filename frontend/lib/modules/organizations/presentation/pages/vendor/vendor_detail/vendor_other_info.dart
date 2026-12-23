import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendor_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class VendorOtherInfo extends GetView<VendorController> {
  const VendorOtherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVendor.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.otherInfo.tr,
              isEditMode: controller.isEditOther.value,
              onPressedEdit: controller.editOtherInfo,
              onPressedSave: controller.updateOtherInfo,
              isLoading: controller.isUpdatingOtherInfo.value,
              isSaveEnabled: controller.isEditOther.value,
              children: [
                LabeledTextField(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
                  labelName: TrConstants.doorNo.tr,
                  keyboardType: TextInputType.datetime,
                  fieldHintText: TrConstants.doorNo.tr,
                  textFieldState: controller.doorNoState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  enabled: controller.isEditOther.value,
                  labelName: TrConstants.floorOrBuildingName.tr,
                  keyboardType: TextInputType.datetime,
                  fieldHintText: TrConstants.floorOrBuildingName.tr,
                  textFieldState: controller.floorState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
                  labelName: TrConstants.addressLine1.tr,
                  keyboardType: TextInputType.datetime,
                  fieldHintText: TrConstants.addressLine1.tr,
                  textFieldState: controller.addressLine1State.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  enabled: controller.isEditOther.value,
                  labelName: TrConstants.addressLine2.tr,
                  keyboardType: TextInputType.datetime,
                  fieldHintText: TrConstants.addressLine2.tr,
                  textFieldState: controller.addressLine2State.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  enabled: controller.isEditOther.value,
                  labelName: TrConstants.landMark.tr,
                  keyboardType: TextInputType.datetime,
                  fieldHintText: TrConstants.landMark.tr,
                  textFieldState: controller.landmarkState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                CountriesDropdown(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
                  selectedValue: controller.selectedCountry?.value,
                  dropdownState: controller.countryState.value,
                  onSelected: controller.onCountryChange,
                ),
                16.vspace,
                StatesDropdown(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
                  selectedValue: controller.selectedState?.value,
                  dropdownState: controller.stateState.value,
                  onSelected: controller.onStateChange,
                ),
                16.vspace,
                DistrictsDropdown(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
                  dropdownState: controller.districtState.value,
                  selectedValue: controller.selectedDistrict?.value,
                  onSelected: controller.onDistrictChange,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  enabled: controller.isEditOther.value,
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
