import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class EmployeeContactInfo extends GetView<EmployeeController> {
  const EmployeeContactInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployee.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Section(
                  title: TrConstants.contactInfo.tr,
                  isEditMode: controller.isEditContact.value,
                  onPressedEdit: controller.editContact,
                  onPressedSave: controller.updateEmployeeContactInfo,
                  isSaveEnabled: controller.isEditContact.value,
                  children: [
                    LabeledTextField(
                      isRequired: true,
                      labelName: TrConstants.email.tr,
                      keyboardType: TextInputType.emailAddress,
                      fieldHintText: TrConstants.email.tr,
                      textFieldState: controller.emailState.value,
                      enabled: controller.isEditContact.value,
                      textInputAction: TextInputAction.next,
                    ),
                    16.vspace,
                    PhoneNumberTextField(
                      isRequired: true,
                      mobileNumberState: controller.mobileNumberState.value,
                      countryCodeState: controller.countryCodeState.value,
                      enabled: controller.isEditContact.value,
                      textInputAction: TextInputAction.next,
                      initialSelection: controller.countryCodeState.text,
                      onSelected: controller.onCountryCodeChange,
                    ),
                    16.vspace,
                    CustomSwitch(
                      value: controller.isWhatsApp.value,
                      onChangedValue: controller.isEditContact.value
                          ? controller.onChangeIsWhatsApp
                          : null,
                      labelText: TrConstants.isWhatsApp.tr,
                    ),
                  ],
                ),
                // SectionTitle(
                //   title: TrConstants.contactInfo.tr,
                //   trailing: Row(
                //     children: [
                //       if (controller.isEditContact.value)
                //         IconButton(
                //           onPressed: controller.isEditContact.value
                //               ? () => controller.updateEmployeeContactInfo()
                //               : null,
                //           icon: Icon(
                //             UIcons.regularRounded.disk,
                //             size: 16,
                //           ),
                //         ),
                //       4.hspace,
                //       if (controller.isEditContact.value &&
                //           controller.isUpdatingEmployee.value) ...[
                //         const SizedBox(
                //           height: 16,
                //           width: 16,
                //           child: CircularProgressIndicator.adaptive(),
                //         ),
                //         4.hspace,
                //       ],
                //       IconButton(
                //         onPressed: controller.editContact,
                //         icon: Icon(
                //           controller.isEditContact.value
                //               ? UIcons.regularRounded.cross
                //               : UIcons.regularRounded.pencil,
                //           size: 16,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                // 12.vspace,
                // Card(
                //   child: Padding(
                //     padding: const EdgeInsets.all(12.0),
                //     child: Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         LabeledTextField(
                //           isRequired: true,
                //           labelName: TrConstants.email.tr,
                //           keyboardType: TextInputType.emailAddress,
                //           fieldHintText: TrConstants.email.tr,
                //           textFieldState: controller.emailState.value,
                //           enabled: controller.isEditContact.value,
                //           textInputAction: TextInputAction.next,
                //         ),
                //         16.vspace,
                //         PhoneNumberTextField(
                //           isRequired: true,
                //           mobileNumberState: controller.mobileNumberState.value,
                //           countryCodeState: controller.countryCodeState.value,
                //           enabled: controller.isEditContact.value,
                //           textInputAction: TextInputAction.next,
                //           countries: controller.branchesController.countries,
                //           initialSelection: controller.selectedCountryCode.value,
                //         ),
                //         16.vspace,
                // CustomSwitch(
                //   value: controller.isWhatsApp.value,
                //   onChangedValue: controller.isEditContact.value
                //       ? controller.onChangeIsWhatsApp
                //       : null,
                //   labelText: TrConstants.isWhatsApp.tr,
                // ),
                //         16.vspace,
                //       ],
                //     ),
                //   ),
                // ),

                16.vspace,
              ],
            ),
    );
  }
}
