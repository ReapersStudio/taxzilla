import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/create_client_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/clients_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/dropdown/users_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateClientCard extends GetView<CreateClientController> {
  final String? agent;

  const CreateClientCard({super.key, this.agent});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createClient.tr,
                ),
                16.vspace,
                SegmentedButton<CreateEnquiryType>(
                  segments: CreateEnquiryType.values
                      .map(
                        (e) => ButtonSegment<CreateEnquiryType>(
                          value: e,
                          label: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              e.name,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                  selected: <CreateEnquiryType>{controller.createType.value},
                  onSelectionChanged: controller.onSelectCreateType,
                  showSelectedIcon: false,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isCreateForExistingClient.value,
                  onChangedValue: controller.onChangeCreateForExistingClient,
                  labelText: 'For Existing Client',
                ),
                16.vspace,
                if (controller.createType.value == CreateEnquiryType.agent) ...[
                  AgentsLabeledDropdown(
                    isRequired: true,
                    labelName: TrConstants.clientAgent.tr,
                    hint: TrConstants.clientAgentName.tr,
                    onSelected: controller.onSelectAgent,
                    dropdownState: controller.agentState.value,
                    selectedValue: controller.agent?.value,
                    onClear: controller.onClearAgent,
                  ),
                  16.vspace,
                ],
                if (!controller.isCreateForExistingClient.value) ...[
                  LabeledTextField(
                    labelName: TrConstants.personName.tr,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.personName.tr,
                    isRequired: true,
                    textFieldState: controller.nameState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace
                ] else ...[
                  ClientsLabeledDropdown(
                    labelName: TrConstants.client.tr,
                    hint: TrConstants.client.tr,
                    onSelected: controller.onSelectClient,
                    selectedValue: controller.selectedExistingClient?.value,
                    dropdownState: controller.existingClientState.value,
                    onClear: controller.onClearClient,
                  ),
                  16.vspace,
                ],
                if (controller.createType.value != CreateEnquiryType.agent &&
                    !controller.isCreateForExistingClient.value) ...[
                  UsersLabeledDropdown(
                    labelName: TrConstants.referredBy.tr,
                    hint: TrConstants.referredBy.tr,
                    dropdownState: controller.referredByState.value,
                    onSelected: controller.onSelectReferredBy,
                    selectedValue: controller.referredBy?.value,
                    onAddUser: controller.onAddUser,
                    onClear: controller.clearReferredBy,
                  ),
                  16.vspace
                ],
                LabeledDropdown(
                  requestFocusOnTap: false,
                  dropDownState: controller.accountTypeState.value,
                  hint: TrConstants.accountType.tr,
                  isRequired: true,
                  items: AccountType.values
                      .map((e) => LabeledDropdownValue(
                            id: e.id,
                            name: e.name,
                          ))
                      .toList(),
                  onSelected: controller.onSelectAccountType,
                  selectedValue: LabeledDropdownValue(
                    id: controller.selectedAccountType.value.id,
                    name: controller.selectedAccountType.value.name,
                  ),
                ),
                16.vspace,
                if (controller.selectedAccountType.value ==
                    AccountType.business) ...[
                  LabeledTextField(
                    labelName: TrConstants.businessName.tr,
                    isRequired: true,
                    keyboardType: TextInputType.name,
                    fieldHintText: TrConstants.businessName.tr,
                    textFieldState: controller.businessNameState.value,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                ],
                CrosLabeledDropdown(
                  labelName: TrConstants.cro.tr,
                  hint: TrConstants.cro.tr,
                  dropdownState: controller.croState.value,
                  onSelected: controller.onSelectCRO,
                  selectedValue: controller.cro?.value,
                  onClear: controller.onClearCRO,
                ),
                16.vspace,
                LabeledTextField(
                  fieldHintText: TrConstants.email.tr,
                  keyboardType: TextInputType.emailAddress,
                  labelName: TrConstants.email.tr,
                  textFieldState: controller.emailState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                PhoneNumberTextField(
                  isRequired: true,
                  mobileNumberState: controller.mobileNumberState.value,
                  countryCodeState: controller.countryCodeState.value,
                  onSelected: controller.onCountryCodeChange,
                  textInputAction: TextInputAction.next,
                  initialSelection:
                      controller.countryCodeState.value.controller.text,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: controller.onChangeIsWhatsApp,
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
                SizedBox(
                  width: context.width,
                  child: PrimaryButton(
                    onPressed: () => controller.isCreateForExistingClient.value
                        ? controller.createClientForExistingUser()
                        : controller.createClient(agentId: agent),
                    isLoading: controller.isCreatingClient.value,
                    label: TrConstants.createClient.tr,
                  ),
                ),
              ],
            ),
    );
  }
}
