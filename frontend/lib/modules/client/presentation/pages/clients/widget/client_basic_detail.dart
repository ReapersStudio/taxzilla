import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ClientBasicDetail extends GetView<ClientController> {
  const ClientBasicDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: controller.isEditBasic.value
            ? TrConstants.editInfo.tr
            : TrConstants.basicInfo.tr,
        isEditMode: controller.isEditBasic.value,
        isSaveEnabled: controller.isEditBasic.value,
        onPressedEdit: controller.editBasic,
        onPressedSave: controller.updateClientBasicDetails,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ProfilePicture.edit(
                image: controller.client?.value.user?.profilePicture,
                userType: UserType.client,
                isHovered: controller.isProfileHovered.value,
                onHoveredProfile: controller.onHoveredProfilePicture,
                onTap: controller.isEditBasic.value
                    ? controller.pickProfileImage
                    : null,
              ),
              12.hspace,
              Expanded(
                child: LabeledTextField(
                  labelName: TrConstants.clientName.tr,
                  fieldHintText: TrConstants.clientNameHintText.tr,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                  enabled: controller.isEditBasic.value,
                ),
              ),
            ],
          ),
          16.vspace,
          LabeledDropdown(
            dropDownState: controller.genderState.value,
            hint: TrConstants.gender.tr,
            requestFocusOnTap: false,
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
            enabled: controller.isEditBasic.value,
            onSelected: controller.onSelectGender,
          ),
        ],
      ),
    );
  }
}
