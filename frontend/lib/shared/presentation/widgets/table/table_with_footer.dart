import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:uicons/uicons.dart';

class TableWithFooter extends StatelessWidget {
  final Widget table;
  final String currentPage;
  final Function()? onFirstPage;
  final Function()? onPreviousPage;
  final Function()? onNextPage;
  final Function()? onLastPage;
  final Function(String? id)? onChangedRowsPerPage;
  final RowsPerPage? selectedRowsPerPage;
  final TextFieldState rowsPerPageState;
  final bool isEmpty;
  final Function()? clearFilter;
  final String? emptyMessage;

  const TableWithFooter({
    super.key,
    required this.table,
    required this.currentPage,
    required this.onFirstPage,
    required this.onLastPage,
    required this.onNextPage,
    required this.onPreviousPage,
    required this.rowsPerPageState,
    this.onChangedRowsPerPage,
    this.selectedRowsPerPage,
    this.emptyMessage,
    this.clearFilter,
    required this.isEmpty,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isEmpty)
          Expanded(child: table)
        else ...[
          Expanded(
            child: HoverableCard(
              color: Get.theme.colorScheme.surface,
              clipBehavior: Clip.antiAlias,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    table,
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width,
                      child: NoContentMessage(
                        title: emptyMessage ?? 'No data found',
                        message: 'Retry with different filter.',
                        image: AppAssets.empty,
                        showBackButton: false,
                        actionButtonName: TrConstants.clearFilter.tr,
                        onPressed: clearFilter,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (!context.isMobile) ...[
              const Text('Rows Per Page'),
              16.hspace,
            ],
            SizedBox(
              height: 48,
              width: 88,
              child: LabeledDropdown(
                showLabelName: false,
                enableSearch: false,
                requestFocusOnTap: false,
                selectedValue: selectedRowsPerPage == null
                    ? null
                    : LabeledDropdownValue(
                        id: selectedRowsPerPage!.id,
                        name: selectedRowsPerPage!.id),
                hint: '-',
                items: RowsPerPage.values
                    .map((e) => LabeledDropdownValue(id: e.id, name: e.id))
                    .toList(),
                dropDownState: rowsPerPageState,
                onSelected: onChangedRowsPerPage,
              ),
            ),
            20.hspace,
            IconButton(
              onPressed: onFirstPage,
              icon: Icon(UIcons.regularRounded.angle_double_small_left),
              tooltip: 'First Page',
            ),
            IconButton(
              onPressed: onPreviousPage,
              icon: Icon(UIcons.regularRounded.angle_small_left),
              tooltip: 'Previous Page',
            ),
            Text(currentPage, style: Get.theme.textTheme.titleMedium),
            IconButton(
              onPressed: onNextPage,
              icon: Icon(UIcons.regularRounded.angle_small_right),
              tooltip: 'Next Page',
            ),
            IconButton(
              onPressed: onLastPage,
              icon: Icon(UIcons.regularRounded.angle_double_small_right),
              tooltip: 'Last Page',
            ),
            if (!context.isMobile) 20.hspace,
          ],
        ),
      ],
    );
  }
}
