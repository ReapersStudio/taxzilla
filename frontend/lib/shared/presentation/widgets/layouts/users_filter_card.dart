import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_multi_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/dropdown/users_multi_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/filter_values.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_filter_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_radio.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_sort_by_layout.dart';

class UsersFilterCard extends GetView<UsersFilterController> {
  final Function() onClosePopover;
  final void Function(FilterValues data) onFilter;
  final void Function() onClearFilter;
  final bool showCro;
  const UsersFilterCard({
    super.key,
    required this.onClosePopover,
    required this.onFilter,
    required this.onClearFilter,
    this.showCro = true,
  });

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
                              onPopOverClose: onClosePopover,
                              sortByTypeState: controller.sortTypeState.value,
                              selectedSortByType:
                                  controller.selectedSortType.value,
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
                                      onChanged: controller.onChangeStatusType,
                                    );
                                  },
                                ),
                              ],
                            ),
                            12.vspace,
                            CountriesMultiDropdown(
                              labelName: TrConstants.country.tr,
                              hint: TrConstants.country.tr,
                              onSelected: controller.onChangeCountries,
                              selectedValues: controller.countriesFilteredData,
                              dropdownState:
                                  controller.countriesFilterState.value,
                            ),
                            8.vspace,
                            StatesMultiDropdown(
                              labelName: TrConstants.state.tr,
                              hint: TrConstants.states.tr,
                              onSelected: controller.onChangeStates,
                              selectedValues: controller.statesFilteredData,
                              dropdownState: controller.statesFilterState.value,
                            ),
                            8.vspace,
                            DistrictsMultiDropdown(
                              labelName: TrConstants.district.tr,
                              hint: TrConstants.districts.tr,
                              onSelected: controller.onChangeDistricts,
                              selectedValues: controller.districtsFilteredData,
                              dropdownState:
                                  controller.districtsFilterState.value,
                            ),
                            8.vspace,
                            if (showCro) ...[
                              EmployeesMultiDropdown(
                                labelName: TrConstants.cro.tr,
                                hint: TrConstants.cro.tr,
                                selectedValues: controller.croFilteredData,
                                dropdownState:
                                    controller.croFilteredState.value,
                                onSelected: controller.onChangeCRO,
                                roles: [UserRole.cro],
                              ),
                              8.vspace,
                            ],
                            EmployeesMultiDropdown(
                              labelName: TrConstants.createdBy.tr,
                              hint: TrConstants.createdBy.tr,
                              selectedValues: controller.createdByFilteredData,
                              dropdownState:
                                  controller.createdByFilteredState.value,
                              onSelected: controller.onChangeCreatedBy,
                            ),
                            8.vspace,
                            UsersMultiDropdown(
                              labelName: TrConstants.referredBy.tr,
                              hint: TrConstants.referredBy.tr,
                              selectedValues: controller.referredByFilteredData,
                              onSelected: controller.onChangeReferedBy,
                              dropdownState:
                                  controller.referredByFilteredState.value,
                            ),
                            8.vspace,
                          ],
                        ),
                      ),
                    ),
                    FilterActionButtons(
                      onClearFilter: () {
                        controller.onFilterClear();
                        onClearFilter();
                      },
                      onFilter: () => onFilter(controller.onFilter()),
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
