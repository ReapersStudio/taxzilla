import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_card.dart';

class VendorsTypesFilterCard extends GetView<VendorTypesController> {
  const VendorsTypesFilterCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => FilterCard(
        sortByTypeState: controller.sortByTypeState.value,
        onClear: controller.onFilter,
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
