import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/industries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/sub_industries_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AccountOtherInfoPage extends GetView<AccountController> {
  const AccountOtherInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.otherInfo.tr,
        children: [
          controller.isFetchingAccount.value
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MultiSelectLabeledDropdown(
                            labelName: TrConstants.coreBusiness.tr,
                            hint: TrConstants.coreBusiness.tr,
                            enabled: controller.isEditMode.value,
                            enableFilter: true,
                            enableSearch: true,
                            showTrailingIcon: false,
                            dropDownState: controller.coreBusinessState.value,
                            items: CoreBusiness.values
                                .map((e) => LabeledDropdownValue(
                                    id: e.id, name: e.name))
                                .toList(),
                            selectedValues: controller.coreBusinesses
                                .map((e) => LabeledDropdownValue(
                                    id: e.id, name: e.name))
                                .toList(),
                            onSelected: !controller.isEditMode.value
                                ? null
                                : controller.onSelectCoreBusiness,
                          ),
                          16.vspace,
                          IndustriesDropdown(
                            dropdownState: controller.industryState.value,
                            selectedValue: controller.selectedIndustry?.value,
                            enabled: controller.isEditMode.value,
                            onSelected: controller.onSelectIndustry,
                          ),
                          16.vspace,
                          SubIndustriesDropdown(
                            dropdownState: controller.subIndustryState.value,
                            selectedValue:
                                controller.selectedSubIndustry?.value,
                            enabled: controller.isEditMode.value,
                            onSelected: controller.onSelectSubIndustry,
                          ),
                          16.vspace,
                          LabeledTextField(
                            labelName: TrConstants.turnOver.tr,
                            fieldHintText: TrConstants.enterTheTurnOver.tr,
                            keyboardType: TextInputType.number,
                            textFieldState: controller.turnOverState.value,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            labelName: TrConstants.incorporationDate.tr,
                            keyboardType: TextInputType.datetime,
                            fieldHintText:
                                TrConstants.enterTheIncorporationDate.tr,
                            textFieldState:
                                controller.incorporationDateState.value,
                            readOnly: true,
                            enabled: controller.isEditMode.value,
                            onTap: controller.pickDate,
                            textInputAction: TextInputAction.next,
                          ),
                          16.vspace,
                          AgentsLabeledDropdown(
                            labelName: TrConstants.agent.tr,
                            hint: TrConstants.agentHintText.tr,
                            onSelected: controller.onSelectAgent,
                            selectedValue: controller.selectedAgent?.value,
                            dropdownState: controller.agentState.value,
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                          // PrimaryButton(
                          //   onPressed: controller.transferAccount,
                          //   isLoading: controller.isTransferring.value,
                          //   label: TrConstants.transfer.tr,
                          // ),
                          CrosLabeledDropdown(
                            labelName: TrConstants.cro.tr,
                            hint: TrConstants.croHintText.tr,
                            onSelected: controller.onSelectCro,
                            selectedValue: controller.selectedCro?.value,
                            dropdownState: controller.croState.value,
                            enabled: controller.isEditMode.value,
                          ),
                        ],
                      ),
                    ),
                    16.hspace,
                    Expanded(
                      child: Column(
                        children: [
                          LabeledTextField(
                            labelName: TrConstants.panNumber.tr,
                            fieldHintText: TrConstants.enterThePanNumber.tr,
                            keyboardType: TextInputType.number,
                            textFieldState: controller.panNoState.value,
                            textInputAction: TextInputAction.next,
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            labelName: TrConstants.employeeCount.tr,
                            fieldHintText: TrConstants.enterTheEmployeeCount.tr,
                            keyboardType: TextInputType.number,
                            textFieldState: controller.employeeCountState.value,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            labelName: TrConstants.cinNumber.tr,
                            fieldHintText: TrConstants.enterTheCinNumber.tr,
                            keyboardType: TextInputType.number,
                            textFieldState: controller.cinNoState.value,
                            textInputAction: TextInputAction.next,
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                          LabeledTextField(
                            labelName: TrConstants.aadharNumber.tr,
                            fieldHintText: TrConstants.enterTheAadharNumber.tr,
                            keyboardType: TextInputType.number,
                            textFieldState: controller.aadharNoState.value,
                            textInputAction: TextInputAction.next,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            enabled: controller.isEditMode.value,
                          ),
                          16.vspace,
                        ],
                      ),
                    ),
                  ],
                )
        ],
      ),
    );
  }
}
