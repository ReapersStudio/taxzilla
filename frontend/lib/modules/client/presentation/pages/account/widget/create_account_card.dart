import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/core_business.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/clients_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/industries_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/sub_industries_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/phone_number_text_field.dart';

class CreateAccountCard extends GetView<AccountsController> {
  final bool showCloseButton;
  const CreateAccountCard({super.key, this.showCloseButton = true});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAccounts.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ActionDrawerHeader(
                  title: TrConstants.createAccount.tr,
                  showCloseButton: showCloseButton,
                ),
                16.vspace,
                ClientsLabeledDropdown(
                  labelName: TrConstants.client.tr,
                  hint: TrConstants.client.tr,
                  onSelected: controller.onSelectClient,
                  selectedValue: controller.selectedClient?.value,
                  dropdownState: controller.clientState.value,
                  onClear: controller.onClearClient,
                  onAddClient: controller.onAddClient,
                ),
                16.vspace,
                CrosLabeledDropdown(
                  labelName: TrConstants.cro.tr,
                  hint: TrConstants.cro.tr,
                  onSelected: controller.onSelectCro,
                  selectedValue: controller.selectedCro?.value,
                  dropdownState: controller.croState.value,
                ),
                16.vspace,
                PhoneNumberTextField(
                  isRequired: true,
                  mobileNumberState: controller.mobileNumberState.value,
                  countryCodeState: controller.countryCodeState.value,
                  onSelected: controller.onCountryCodeChange,
                  textInputAction: TextInputAction.next,
                  initialSelection: controller.countryCodeState.text,
                ),
                16.vspace,
                CustomSwitch(
                  value: controller.isWhatsApp.value,
                  onChangedValue: controller.onChangeIsWhatsApp,
                  labelText: TrConstants.isWhatsApp.tr,
                ),
                16.vspace,
                LabeledTextField(
                  labelName: TrConstants.primaryEmail.tr,
                  keyboardType: TextInputType.emailAddress,
                  fieldHintText: TrConstants.primaryEmail.tr,
                  textFieldState: controller.primaryEmailState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledTextField(
                  fieldHintText: 'Name of the account',
                  isRequired: true,
                  labelName: TrConstants.name.tr,
                  keyboardType: TextInputType.name,
                  textFieldState: controller.nameState.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledDropdown(
                  isRequired: true,
                  requestFocusOnTap: false,
                  hint: TrConstants.accountType.tr,
                  items: AccountType.values
                      .map((e) => LabeledDropdownValue(
                            id: e.id,
                            name: e.name,
                          ))
                      .toList(),
                  onSelected: controller.onSelectAccountType,
                  selectedValue: controller.selectedAccountType == null
                      ? null
                      : LabeledDropdownValue(
                          id: controller.selectedAccountType!.value.id,
                          name: controller.selectedAccountType!.value.name,
                        ),
                  dropDownState: controller.accountTypeState.value,
                ),
                16.vspace,
                MultiSelectLabeledDropdown(
                  hint: TrConstants.coreBusiness.tr,
                  enableFilter: true,
                  enableSearch: true,
                  showTrailingIcon: false,
                  dropDownState: controller.coreBusinessState.value,
                  items: CoreBusiness.values
                      .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                      .toList(),
                  selectedValues: controller.coreBusinesses
                      .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                      .toList(),
                  onSelected: controller.onSelectCoreBusiness,
                ),
                16.vspace,
                IndustriesDropdown(
                  onSelected: controller.onSelectIndustry,
                  selectedValue: controller.selectedIndustry?.value,
                  dropdownState: controller.industryState.value,
                ),
                16.vspace,
                SubIndustriesDropdown(
                  onSelected: controller.onSelectSubIndustry,
                  selectedValue: controller.selectedSubIndustry?.value,
                  dropdownState: controller.subIndustryState.value,
                ),
                16.vspace,
                SizedBox(
                  height: AppSizes.button,
                  width: context.width,
                  child: PrimaryButton(
                    label: TrConstants.createAccount.tr,
                    onPressed: controller.createAccount,
                    isLoading: controller.isCreatingAccount.value,
                  ),
                ),
              ],
            ),
    );
  }
}
