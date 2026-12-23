import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_card.dart';

class DesignationsFilterCard extends GetView<DesignationsController> {
  const DesignationsFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => FilterCard(
        sortByTypeState: controller.sortByTypeState.value,
        onClear: controller.onFilterClear,
        onFilter: controller.onFilter,
        isAscending: controller.isAscending.value,
        onChangedFilter: controller.onChangedFilter,
        onSortOrderChange: controller.onSortOrderChange,
        onSelectedSortType: controller.onSortTypeChange,
        selectedFilterType: controller.selectedStatusType.value,
        selectedSortByType: controller.selectedSortByType.value,
        onPopOverClose: controller.onPopOverClose,
      ),
    );
  }
}
