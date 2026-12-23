import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/departments_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateDepartmentCard extends GetView<DepartmentsController> {
  const CreateDepartmentCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: controller.isEdit.value
                ? TrConstants.updateDepartment.tr
                : TrConstants.createDepartment.tr,
          ),
          16.vspace,
          Obx(
            () => LabeledTextField(
              isRequired: true,
              labelName: TrConstants.departmentName.tr,
              keyboardType: TextInputType.name,
              fieldHintText: TrConstants.departmentName.tr,
              textFieldState: controller.departmentNameState.value,
              textInputAction: TextInputAction.next,
            ),
          ),
          16.vspace,
          LabeledTextField(
            labelName: TrConstants.description.tr,
            keyboardType: TextInputType.text,
            fieldHintText: TrConstants.description.tr,
            textFieldState: controller.descriptionState.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.code.tr,
            keyboardType: TextInputType.text,
            fieldHintText: TrConstants.code.tr,
            textFieldState: controller.codeState.value,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (p0) => controller.createOrUpdateDepartment(),
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            child: PrimaryButton(
              onPressed: controller.createOrUpdateDepartment,
              isLoading: controller.isCreatingDepartment.value,
              label: controller.isEdit.value
                  ? TrConstants.updateDepartment.tr
                  : TrConstants.createDepartment.tr,
            ),
          ),
        ],
      ),
    );
  }
}
