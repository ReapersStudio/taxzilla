import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/create_enquiry_card.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/enquiries_table.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/table_with_footer.dart';
import 'package:uicons/uicons.dart';

class EnquiriesPage extends GetView<EnquiriesController> {
  const EnquiriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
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
                        TrConstants.enquiry.tr,
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (controller.isFilter) ...[
                      ShrinkableSecondaryButton(
                        icon: UIcons.regularRounded.cross_small,
                        label: TrConstants.clearFilter.tr,
                        onPressed: controller.onFilterClear,
                      ),
                      8.hspace,
                    ],
                    ShrinkablePrimaryButton(
                      onPressed: controller.isPermissionDenied.value
                          ? null
                          : controller.openDrawer,
                      label: 'New Enquiry',
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
                16.vspace,
                Expanded(
                  child: TableWithFooter(
                    table: const EnquiriesTable(),
                    isEmpty: !controller.isFetchingEnquiries.value &&
                        controller.enquiries.isEmpty,
                    emptyMessage: 'No Enquiries Found',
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
      endDrawer: const CustomDrawer(
        content: CreateEnquiryCard(),
      ),
      onEndDrawerChanged: controller.onEndDrawerChanged,
    );
  }
}
