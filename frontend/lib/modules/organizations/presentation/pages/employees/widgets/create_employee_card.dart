import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/branches_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/departments/widgets/departments_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/designations_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:uicons/uicons.dart';

class CreateEmployeeCard extends GetView<EmployeesController> {
  final bool showCloseButton;

  const CreateEmployeeCard({super.key, this.showCloseButton = true});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployees.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createEmployee.tr,
                  showCloseButton: showCloseButton,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.employeeName.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.employeeNameHint.tr,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.email.tr,
                  keyboardType: TextInputType.emailAddress,
                  fieldHintText: TrConstants.email.tr,
                  textFieldState: controller.emailState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.password.tr,
                  keyboardType: TextInputType.visiblePassword,
                  fieldHintText: TrConstants.password.tr,
                  textFieldState: controller.passwordState.value,
                  onChanged: controller.onPasswordChange,
                  suffixIcon: IconButton(
                    onPressed: controller.updatePasswordVisible,
                    icon: controller.passwordVisible.value
                        ? Icon(
                            UIcons.regularStraight.eye,
                          )
                        : Icon(
                            UIcons.regularStraight.crossed_eye,
                          ),
                  ),
                  obscureText:
                      controller.passwordVisible.value != true ? true : false,
                  textInputAction: TextInputAction.next,
                  maxLines: 1,
                ),
                16.vspace,
                PhoneNumberTextField(
                  isRequired: true,
                  mobileNumberState: controller.mobileNumberState.value,
                  countryCodeState: controller.countryCodeState.value,
                  initialSelection: controller.countryCodeState.text,
                  onSelected: controller.onCountryCodeChange,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: (bool value) {
                    value = controller.isWhatsApp(
                      !controller.isWhatsApp.value,
                    );
                  },
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
                BranchesLabeledDropdown(
                  isRequired: true,
                  dropdownState: controller.branchState.value,
                  labelName: TrConstants.branch.tr,
                  hint: TrConstants.branch.tr,
                  selectedValue: controller.selectedBranch?.value,
                  onSelected: controller.onBranchChange,
                ),
                16.vspace,
                DepartmentsDropdown(
                  isRequired: true,
                  dropdownState: controller.departmentState.value,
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
                ),
                16.vspace,
                LabeledTextField(
                  isRequired: true,
                  labelName: TrConstants.employeeId.tr,
                  keyboardType: TextInputType.text,
                  fieldHintText: TrConstants.employeeId.tr,
                  textFieldState: controller.employeeIdState.value,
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
                          (e) => LabeledDropdownValue(id: e.name, name: e.name))
                      .toList(),
                ),
                16.vspace,
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: controller.createEmployee,
                    isLoading: controller.isCreatingEmployee.value,
                    label: TrConstants.createEmployee.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
