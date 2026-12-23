import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/widgets/services_filter_card.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/services/widgets/services_table.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/search_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/table_with_footer.dart';
import 'package:uicons/uicons.dart';

class ServicesPage extends GetView<ServicesController> {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: context.m.allPadding,
          child: Obx(
            () => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        TrConstants.services.tr,
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (controller.isSearchExpanded.value) ...[
                      Expanded(
                        child: SearchField(
                          textFieldState: controller.searchState.value,
                          onChanged: controller.onSearchChanged,
                          onFieldSubmitted: (_) => controller.searchServices(),
                          suffixIcon: IconButton(
                            onPressed: controller.showCancelSearch.value
                                ? controller.clearSearch
                                : controller.searchServices,
                            icon: Icon(
                              controller.showCancelSearch.value
                                  ? UIcons.regularRounded.cross_small
                                  : UIcons.regularRounded.search,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                      4.hspace,
                    ],
                    if (!controller.isSearchExpanded.value)
                      IconButton(
                        onPressed: controller.isPermissionDenied.value
                            ? null
                            : controller.onExpand,
                        icon: Icon(
                          UIcons.regularRounded.search,
                        ),
                      ),
                    Padding(
                      padding: 12.horizontalPadding,
                      child: Popover(
                        controller: controller.popoverController,
                        direction: PopoverDirection.center,
                        popupBuilder: (context) {
                          return const ServicesFilterCard();
                        },
                        child: IconButton(
                          onPressed: controller.isPermissionDenied.value
                              ? null
                              : controller.popoverController.show,
                          icon: Icon(
                            UIcons.regularStraight.filter,
                          ),
                        ),
                      ),
                    ),
                    ShrinkablePrimaryButton(
                      onPressed: controller.isPermissionDenied.value
                          ? null
                          : controller.onCreate,
                      label: 'New Service',
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
                16.vspace,
                Expanded(
                  child: TableWithFooter(
                    table: const ServicesTable(),
                    isEmpty: !controller.isFetchingServices.value &&
                        controller.servicesData.isEmpty,
                    emptyMessage: 'No Services Found',
                    clearFilter: controller.onFilterClear,
                    currentPage: controller.currentPage,
                    onFirstPage: controller.canGoToPreviousPage
                        ? () => controller.firstPage()
                        : null,
                    onLastPage: controller.canGoToNextPage
                        ? () => controller.lastPage()
                        : null,
                    onNextPage: controller.canGoToNextPage
                        ? () => controller.nextPage()
                        : null,
                    onPreviousPage: controller.canGoToPreviousPage
                        ? () => controller.previousPage()
                        : null,
                    onChangedRowsPerPage: controller.changedLimit,
                    selectedRowsPerPage:
                        controller.limit.value.toString().toRowsPerPage(),
                    rowsPerPageState: controller.rowsPerPageState.value,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
