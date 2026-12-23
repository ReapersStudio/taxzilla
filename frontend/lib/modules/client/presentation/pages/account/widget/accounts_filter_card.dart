import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/entity_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/widget/clients_multi_dropdown.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/industry/industries_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/industry/widgets/sub_industry/sub_industries_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_multi_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_radio.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_sort_by_layout.dart';

class AccountsFilterCard extends GetView<AccountsController> {
  const AccountsFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Material(
        type: MaterialType.transparency,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            constraints: BoxConstraints(
              maxHeight: double.infinity,
              maxWidth:
                  context.isDesktop ? context.width / 3 : context.width / 2,
            ),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            FilterSortByLayout(
                              onPopOverClose: controller.onPopOverClose,
                              sortByTypeState: controller.sortByTypeState.value,
                              selectedSortByType:
                                  controller.selectedSortByType.value,
                              onSelectedSortType: controller.onSortTypeChange,
                              onSortOrderChange: controller.onSortOrderChange,
                              isAscending: controller.isAscending.value,
                            ),
                            16.vspace,
                            Text(
                              TrConstants.filter.tr,
                              style: Get.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            16.vspace,
                            Flex(
                              crossAxisAlignment: context.isDesktop
                                  ? CrossAxisAlignment.center
                                  : CrossAxisAlignment.start,
                              direction: context.isDesktop
                                  ? Axis.horizontal
                                  : Axis.vertical,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: <Widget>[
                                Text(
                                  TrConstants.status.tr,
                                  style: context.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                ...FilterType.values.map(
                                  (e) {
                                    return LabeledRadio(
                                      label: e.name,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 5.0,
                                      ),
                                      value: e,
                                      groupValue:
                                          controller.selectedStatusType.value,
                                      onChanged: (FilterType? value) {
                                        controller.selectedStatusType.value =
                                            value;
                                      },
                                    );
                                  },
                                ),
                              ],
                            ),
                            16.vspace,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: LabeledDropdown(
                                dropDownState:
                                    controller.accountTypeState.value,
                                labelName: TrConstants.accountType.tr,
                                hint: TrConstants.accountType.tr,
                                requestFocusOnTap: false,
                                selectedValue:
                                    controller.selectedAccountTypeFilter == null
                                        ? null
                                        : LabeledDropdownValue(
                                            id: controller
                                                .selectedAccountTypeFilter!
                                                .value
                                                .id,
                                            name: controller
                                                .selectedAccountTypeFilter!
                                                .value
                                                .name,
                                          ),
                                items: AccountType.values
                                    .map(
                                      (e) => LabeledDropdownValue(
                                          id: e.id, name: e.name),
                                    )
                                    .toList(),
                                onSelected: controller.onAccountTypeChange,
                              ),
                            ),
                            16.vspace,
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              child: LabeledDropdown(
                                dropDownState: controller.entityTypeState.value,
                                labelName: TrConstants.entityType.tr,
                                hint: TrConstants.entityType.tr,
                                requestFocusOnTap: false,
                                selectedValue:
                                    controller.selectedEntityTypeFilter == null
                                        ? null
                                        : LabeledDropdownValue(
                                            id: controller
                                                .selectedEntityTypeFilter!
                                                .value
                                                .id,
                                            name: controller
                                                .selectedEntityTypeFilter!
                                                .value
                                                .name,
                                          ),
                                items: EntityType.values
                                    .map(
                                      (e) => LabeledDropdownValue(
                                          id: e.id, name: e.name),
                                    )
                                    .toList(),
                                onSelected: controller.onEntityTypeChange,
                              ),
                            ),
                            16.vspace,
                            AgentsMultiDropdown(
                              hint: TrConstants.agent.tr,
                              labelName: TrConstants.agent.tr,
                              selectedValues: controller.selectedAgentsData,
                              dropdownState: controller.agentFilterState.value,
                              onSelected: controller.onChangeAgents,
                            ),
                            16.vspace,
                            ClientsMultiDropdown(
                              hint: TrConstants.client.tr,
                              labelName: TrConstants.client.tr,
                              selectedValues: controller.selectedClientsData,
                              dropdownState: controller.clientFilterState.value,
                              onSelected: controller.onChangeClients,
                            ),
                            16.vspace,
                            EmployeesMultiDropdown(
                              labelName: TrConstants.cro.tr,
                              hint: TrConstants.cro.tr,
                              selectedValues: controller.croFilteredData,
                              dropdownState: controller.croFilterState.value,
                              onSelected: controller.onChangeCRO,
                              roles: [UserRole.cro],
                            ),
                            16.vspace,
                            IndustriesMultiDropdown(
                              labelName: TrConstants.industry.tr,
                              hint: TrConstants.industry.tr,
                              selectedValues: controller.selectedIndustriesData,
                              dropdownState:
                                  controller.industriesFilterState.value,
                              onSelected: controller.onChangeIndustries,
                            ),
                            16.vspace,
                            SubIndustriesMultiDropdown(
                              labelName: TrConstants.subIndustry.tr,
                              hint: TrConstants.subIndustry.tr,
                              dropdownState:
                                  controller.subIndustriesFilterState.value,
                              selectedValues:
                                  controller.selectedSubIndustriesData,
                              onSelected: controller.onChangeSubIndustries,
                            ),
                            16.vspace,
                          ],
                        ),
                      ),
                    ),
                    FilterActionButtons(
                      onClearFilter: controller.onFilterClear,
                      onFilter: controller.onFilter,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
