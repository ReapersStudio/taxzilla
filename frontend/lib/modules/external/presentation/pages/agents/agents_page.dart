import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agents_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/agents_table.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_card.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/search_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/users_filter_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/table_with_footer.dart';
import 'package:uicons/uicons.dart';

class AgentsPage extends GetView<AgentsController> {
  const AgentsPage({super.key});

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
                        TrConstants.agent.tr,
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (controller.isSearchExpanded.value) ...[
                      Expanded(
                        child: SearchField(
                          textFieldState: controller.searchState.value,
                          onChanged: controller.onSearchChanged,
                          onFieldSubmitted: (_) => controller.searchAgents(),
                          suffixIcon: IconButton(
                            onPressed: controller.showCancelSearch.value
                                ? controller.clearSearch
                                : controller.searchAgents,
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                      ),
                      child: Popover(
                        controller: controller.popoverController,
                        direction: PopoverDirection.center,
                        popupBuilder: (context) {
                          return UsersFilterCard(
                            onClosePopover: controller.onPopOverClose,
                            onClearFilter: controller.clearFilter,
                            onFilter: controller.filterAgents,
                            showCro: false,
                          );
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
                          : controller.openEndDrawer,
                      label: 'New Agent',
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
                16.vspace,
                Expanded(
                  child: TableWithFooter(
                    table: AgentsTable(),
                    isEmpty: !controller.isFetchingAgents.value &&
                        controller.agentsData.isEmpty,
                    emptyMessage: 'No Agents Found',
                    clearFilter: controller.clearFilter,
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
        content: CreateAgentCard(showCloseButton: true),
      ),
      onEndDrawerChanged: controller.clear,
    );
  }
}
