import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/branches_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/departments/widgets/departments_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/designations_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class EmployeeOtherInfo extends GetView<EmployeeController> {
  const EmployeeOtherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.otherInfo.tr,
        isEditMode: controller.isEdit.value,
        onPressedEdit: controller.editEmployee,
        onPressedSave: controller.updateEmployee,
        isSaveEnabled: controller.isEdit.value,
        children: [
          BranchesLabeledDropdown(
            isRequired: true,
            dropdownState: controller.branchState.value,
            labelName: TrConstants.branch.tr,
            hint: TrConstants.branch.tr,
            enabled: controller.isEdit.value,
            selectedValue: controller.selectedBranch?.value,
            onSelected: controller.onBranchChange,
          ),
          16.vspace,
          DepartmentsDropdown(
            isRequired: true,
            dropdownState: controller.departmentState.value,
            enabled: controller.isEdit.value,
            labelName: TrConstants.department.tr,
            hint: TrConstants.department.tr,
            selectedValue: controller.selectedDepartment?.value,
            onSelected: controller.onDepartmentChange,
          ),
          16.vspace,
          DesignationsDropdown(
            isRequired: true,
            dropdownState: controller.designationState.value,
            labelName: TrConstants.designation.tr,
            hint: TrConstants.designation.tr,
            enabled: controller.isEdit.value,
            selectedValue: controller.selectedDesignation?.value,
            onSelected: controller.onDesignationChange,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.joinedOn.tr,
            keyboardType: TextInputType.datetime,
            fieldHintText: TrConstants.joinedOn.tr,
            textFieldState: controller.joinedOnState.value,
            readOnly: true,
            onTap: controller.pickDate,
            textInputAction: TextInputAction.next,
            enabled: controller.isEdit.value,
          ),
          16.vspace,
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.employeeId.tr,
            keyboardType: TextInputType.text,
            fieldHintText: TrConstants.enterEmployeeId.tr,
            textFieldState: controller.employeeIdState.value,
            enabled: controller.isEdit.value,
            textInputAction: TextInputAction.next,
          ),
        ],
      ),
      //  Column(
      //   children: [
      //     SectionTitle(
      //       title: TrConstants.otherInfo.tr,
      //       trailing: Row(
      //         children: [
      //           if (controller.isEdit.value)
      //             IconButton(
      //               onPressed: controller.isEdit.value
      //                   ? () => controller.updateEmployee()
      //                   : null,
      //               icon: Icon(
      //                 UIcons.regularRounded.disk,
      //                 size: 16,
      //               ),
      //             ),
      //           4.hspace,
      //           if (controller.isEdit.value &&
      //               controller.isUpdatingEmployee.value) ...[
      //             const SizedBox(
      //               height: 16,
      //               width: 16,
      //               child: CircularProgressIndicator.adaptive(),
      //             ),
      //             4.hspace,
      //           ],
      //           IconButton(
      //             onPressed: controller.editEmployee,
      //             icon: Icon(
      //               controller.isEdit.value
      //                   ? UIcons.regularRounded.cross
      //                   : UIcons.regularRounded.pencil,
      //               size: 16,
      //             ),
      //           ),
      //         ],
      //       ),
      //     ),
      //     Card(
      //       child: Padding(
      //         padding: const EdgeInsets.all(12.0),
      //         child: Obx(
      //           () => Column(
      //             children: [
      //               LabeledDropdown(
      //                 isRequired: true,
      //                 dropDownState: controller.branchState.value,
      //                 hint: TrConstants.branch.tr,
      //                 enabled: controller.isEdit.value,
      //                 selectedValue: controller.selectedBranch == null
      //                     ? null
      //                     : LabeledDropdownValue(
      //                         id: controller.selectedBranch!.value.id,
      //                         name: controller.selectedBranch!.value.name,
      //                       ),
      //                 items: controller.branches
      //                     .map((e) =>
      //                         LabeledDropdownValue(id: e.id, name: e.name))
      //                     .toList(),
      //                 onSelected: controller.onBranchChange,
      //               ),
      //               16.vspace,
      //               LabeledDropdown(
      //                 isRequired: true,
      //                 dropDownState: controller.departmentState.value,
      //                 enabled: controller.isEdit.value,
      //                 hint: TrConstants.department.tr,
      //                 selectedValue: controller.selectedDepartment == null
      //                     ? null
      //                     : LabeledDropdownValue(

      //                         id: controller.selectedDepartment!.value.id,
      //                         name: controller.selectedDepartment!.value.name,
      //                       ),
      //                 items: controller.departments
      //                     .map((e) =>
      //                         LabeledDropdownValue(id: e.id, name: e.name))
      //                     .toList(),
      //                 onSelected: controller.onDepartmentChange,
      //               ),
      //               16.vspace,
      //               LabeledDropdown(
      //                 isRequired: true,
      //                 dropDownState: controller.designationState.value,
      //                 hint: TrConstants.designation.tr,
      //                 enabled: controller.isEdit.value,
      //                 selectedValue: controller.selectedDesignation == null
      //                     ? null
      //                     : LabeledDropdownValue(
      //                         id: controller.selectedDesignation!.value.id,
      //                         name: controller.selectedDesignation!.value.name,
      //                       ),
      //                 items: controller.designations
      //                     .map((e) =>
      //                         LabeledDropdownValue(id: e.id, name: e.name))
      //                     .toList(),
      //                 onSelected: controller.onDesignationChange,
      //               ),
      //               16.vspace,
      //               LabeledTextField(
      //                 isRequired: true,
      //                 labelName: TrConstants.joinedOn.tr,
      //                 keyboardType: TextInputType.datetime,
      //                 fieldHintText: TrConstants.joinedOn.tr,
      //                 textFieldState: controller.joinedOnState.value,
      //                 readOnly: true,
      //                 onTap: controller.pickDate,
      //                 textInputAction: TextInputAction.next,
      //                 enabled: controller.isEdit.value,
      //               ),
      //               16.vspace,
      //               LabeledTextField(
      //                 isRequired: true,
      //                 labelName: TrConstants.employeeId.tr,
      //                 keyboardType: TextInputType.text,
      //                 fieldHintText: TrConstants.enterEmployeeId.tr,
      //                 textFieldState: controller.employeeIdState.value,
      //                 enabled: controller.isEdit.value,
      //                 textInputAction: TextInputAction.next,
      //               ),
      //             ],
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
