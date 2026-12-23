import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/countries/widgets/countries_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/districts/widgets/districts_multi_dropdown.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/states/widgets/states_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/branches/widgets/branches_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/departments/widgets/departments_multi_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/designations_multi_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_radio.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_sort_by_layout.dart';

class EmployeeFilterCard extends GetView<EmployeesController> {
  const EmployeeFilterCard({super.key});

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
                            BranchesMultiDropdown(
                              labelName: TrConstants.branch.tr,
                              hint: TrConstants.branch.tr,
                              selectedValues: controller.branchesFilteredData,
                              dropdownState:
                                  controller.branchesFilterState.value,
                              onSelected: controller.onChangeBranches,
                            ),
                            16.vspace,
                            DepartmentsMultiDropdown(
                              labelName: TrConstants.department.tr,
                              hint: TrConstants.departments.tr,
                              selectedValues:
                                  controller.departmentsFilteredData,
                              dropdownState:
                                  controller.departmentsFilterState.value,
                              onSelected: controller.onChangeDepartments,
                            ),
                            16.vspace,
                            DesignationsMultiDropdown(
                              labelName: TrConstants.designation.tr,
                              hint: TrConstants.designations.tr,
                              selectedValues:
                                  controller.designationsFilteredData,
                              dropdownState:
                                  controller.designationsFilterState.value,
                              onSelected: controller.onChangeDesignations,
                            ),
                            16.vspace,
                            CountriesMultiDropdown(
                              labelName: TrConstants.country.tr,
                              hint: TrConstants.countries.tr,
                              selectedValues: controller.countriesFilteredData,
                              dropdownState:
                                  controller.countriesFilterState.value,
                              onSelected: controller.onChangeCountries,
                            ),
                            16.vspace,
                            StatesMultiDropdown(
                              labelName: TrConstants.state.tr,
                              hint: TrConstants.states.tr,
                              dropdownState: controller.statesFilterState.value,
                              selectedValues: controller.statesFilteredData,
                              onSelected: controller.onChangeStates,
                            ),
                            16.vspace,
                            DistrictsMultiDropdown(
                              labelName: TrConstants.district.tr,
                              hint: TrConstants.districts.tr,
                              dropdownState:
                                  controller.districtsFilterState.value,
                              selectedValues: controller.districtsFilteredData,
                              onSelected: controller.onChangeDistricts,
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
