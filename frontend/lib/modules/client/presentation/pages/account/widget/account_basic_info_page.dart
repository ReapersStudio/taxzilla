import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/entity_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AccountBasicInfoPage extends GetView<AccountController> {
  const AccountBasicInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.basicInfo.tr,
        children: [
          Row(
            children: [
              ProfilePicture.edit(
                image: controller.selectedAccount?.value.picture,
                isHovered: controller.isProfileHovered.value,
                onHoveredProfile: controller.onHoveredPicture,
                onTap:
                    controller.isEditMode.value ? controller.pickImage : null,
              ),
              16.hspace,
              Expanded(
                child: LabeledTextField(
                  labelName: TrConstants.name.tr,
                  fieldHintText: TrConstants.enterYourName.tr,
                  isRequired: true,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                  enabled: controller.isEditMode.value,
                ),
              ),
            ],
          ),
          32.vspace,
          LabeledDropdown(
            labelName: TrConstants.accountType.tr,
            dropDownState: controller.accountTypeState.value,
            hint: TrConstants.accountTypeHintText.tr,
            selectedValue: controller.selectedAccountType == null
                ? null
                : LabeledDropdownValue(
                    id: controller.selectedAccountType!.value.id,
                    name: controller.selectedAccountType!.value.name,
                  ),
            items: AccountType.values
                .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                .toList(),
            enabled: controller.isEditMode.value,
            isRequired: true,
            requestFocusOnTap: false,
            onSelected: controller.onSelectAccountType,
          ),
          16.vspace,
          LabeledDropdown(
            labelName: TrConstants.entityType.tr,
            dropDownState: controller.entityTypeState.value,
            hint: TrConstants.entityTypeHintText.tr,
            selectedValue: controller.selectedEntityType == null
                ? null
                : LabeledDropdownValue(
                    id: controller.selectedEntityType!.value.id,
                    name: controller.selectedEntityType!.value.name,
                  ),
            items: EntityType.values
                .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                .toList(),
            enabled: controller.isEditMode.value,
            isRequired: true,
            onSelected: controller.onSelectEntityType,
          ),
          16.vspace
        ],
      ),
    );
  }
}
