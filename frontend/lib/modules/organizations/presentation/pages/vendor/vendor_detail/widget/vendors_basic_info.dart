import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendor_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/create_vendors/vendor_type_drop_down.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class VendorsBasicInfo extends GetView<VendorController> {
  const VendorsBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVendor.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.basicInfo.tr,
              isEditMode: controller.isEditBasic.value,
              onPressedEdit: controller.editBasic,
              onPressedSave: controller.updateBasicInfo,
              isLoading: controller.isUpdatingBasicInfo.value,
              isSaveEnabled: controller.isEditBasic.value,
              children: [
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.vendorName.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.vendorNameHint.tr,
                  textFieldState: controller.nameState.value,
                  enabled: controller.isEditBasic.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledDropdown(
                  isRequired: true,
                  dropDownState: controller.genderState.value,
                  hint: TrConstants.gender.tr,
                  enabled: controller.isEditBasic.value,
                  selectedValue: LabeledDropdownValue(id: '1', name: '2'),
                  items: Gender.values
                      .map(
                          (e) => LabeledDropdownValue(id: e.name, name: e.name))
                      .toList(),
                  onSelected: controller.onSelectGender,
                ),
                16.vspace,
                LabeledTextField(
                  readOnly: true,
                  enabled: controller.isEditBasic.value,
                  labelName: TrConstants.dateOfBirth.tr,
                  fieldHintText: TrConstants.dateOfBirth.tr,
                  textFieldState: controller.dobState.value,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  onTap: controller.selectDOB,
                ),
                16.vspace,
                VendorTypeDropDown(
                  isRequired: true,
                  onSelected: controller.onSelectVendorType,
                  enabled: controller.isEditBasic.value,
                  selectedValues: controller.selectedVendorTypes,
                ),
              ],
            ),
    );
  }
}
