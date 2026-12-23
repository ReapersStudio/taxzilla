import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ClientAddressInfo extends GetView<ClientController> {
  const ClientAddressInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.addressInfo.tr,
        isEditMode: controller.isEditAddress.value,
        onPressedEdit: controller.editAddress,
        isSaveEnabled: controller.isEditAddress.value,
        onPressedSave: controller.updateClientAddressDetails,
        children: [
          Row(
            children: [
              Expanded(
                child: LabeledTextField(
                  labelName: TrConstants.doorNo.tr,
                  fieldHintText: TrConstants.doorNo.tr,
                  textFieldState: controller.doorNoState.value,
                  textInputAction: TextInputAction.next,
                  enabled: controller.isEditAddress.value,
                ),
              ),
              8.hspace,
              Expanded(
                child: LabeledTextField(
                  labelName: TrConstants.floorOrBuildingName.tr,
                  fieldHintText: TrConstants.floorOrBuildingName.tr,
                  textFieldState: controller.floorState.value,
                  enabled: controller.isEditAddress.value,
                  textInputAction: TextInputAction.next,
                ),
              ),
            ],
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.addressLine1.tr,
            fieldHintText: TrConstants.addressLine1.tr,
            textFieldState: controller.addressLine1State.value,
            enabled: controller.isEditAddress.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.addressLine2.tr,
            fieldHintText: TrConstants.addressLine2.tr,
            textFieldState: controller.addressLine2State.value,
            enabled: controller.isEditAddress.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.landMark.tr,
            fieldHintText: TrConstants.landMark.tr,
            textFieldState: controller.landmarkState.value,
            enabled: controller.isEditAddress.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          CountriesDropdown(
            dropdownState: controller.countryState.value,
            selectedValue: controller.selectedCountry?.value,
            enabled: controller.isEditAddress.value,
            onSelected: controller.onCountryChange,
          ),
          16.vspace,
          StatesDropdown(
            dropdownState: controller.stateState.value,
            selectedValue: controller.selectedState?.value,
            enabled: controller.isEditAddress.value,
            onSelected: controller.onStateChange,
          ),
          16.vspace,
          DistrictsDropdown(
            dropdownState: controller.districtState.value,
            selectedValue: controller.selectedDistrict?.value,
            enabled: controller.isEditAddress.value,
            onSelected: controller.onDistrictChange,
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.pinCode.tr,
            fieldHintText: TrConstants.pinCode.tr,
            textFieldState: controller.pincodeState.value,
            enabled: controller.isEditAddress.value,
            textInputAction: TextInputAction.done,
          ),
        ],
      ),
    );
  }
}
