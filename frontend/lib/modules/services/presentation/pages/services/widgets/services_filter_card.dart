import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/approval_status.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/vertical/widgets/verticals_multi_dropdown.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_radio.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_sort_by_layout.dart';

class ServicesFilterCard extends GetView<ServicesController> {
  const ServicesFilterCard({super.key});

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
                  context.isDesktop ? context.width / 3 : context.width / 1.5,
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
                            LabeledDropdown(
                              labelName: TrConstants.approvalStatus.tr,
                              hint: TrConstants.approvalStatus.tr,
                              dropDownState:
                                  controller.approvalStatusState.value,
                              items: ApprovalStatus.values
                                  .map(
                                    (e) => LabeledDropdownValue(
                                      id: e.name,
                                      name: e.name,
                                    ),
                                  )
                                  .toList(),
                              onSelected:
                                  controller.onChangedApprovalStatusFilter,
                            ),
                            16.vspace,
                            VerticalsMultiDropdown(
                              labelName: TrConstants.vertical.tr,
                              hint: TrConstants.vertical.tr,
                              selectedValues: controller.verticalsFilteredData,
                              onSelected: controller.onChangeVertical,
                              dropdownState:
                                  controller.verticalsFilterState.value,
                            ),
                            4.vspace,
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
