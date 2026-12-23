import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_source.dart';

class DataTable<T> extends StatelessWidget {
  final String? Function(T data, int index, String column)? cellBuilder;
  final List<GridColumn> columns;
  final DataGridController? controller;
  final List<T>? data;
  final void Function(String id)? onEdit;
  final void Function(String id)? onDelete;
  final void Function(String id)? openDocument;
  final void Function(String id)? onActivateDeactivate;
  final void Function(int index)? onCellTap;
  final void Function(String id)? onClickEditOption;
  final void Function(String id)? onClickDeleteOption;
  final UserType userType;
  final DataGridSource? dataSource;
  final ColumnWidthMode? columnWidthMode;
  final bool Function(ColumnResizeUpdateDetails details)? onColumnResizeUpdate;
  final int? frozenColumnsCount;
  final int footerFrozenColumnsCount;
  final GridLinesVisibility? gridLinesVisibility;
  final GridLinesVisibility? headerLinesVisibility;
  final Clip? clipBehaviour;
  final Widget? footer;
  final double? rowHeight;
  final bool isEmpty;

  const DataTable({
    super.key,
    required this.columns,
    this.cellBuilder,
    this.data,
    this.controller,
    this.onEdit,
    this.onDelete,
    this.onActivateDeactivate,
    this.onCellTap,
    this.onClickDeleteOption,
    this.onClickEditOption,
    this.dataSource,
    this.columnWidthMode,
    this.onColumnResizeUpdate,
    this.frozenColumnsCount,
    this.openDocument,
    this.footerFrozenColumnsCount = 0,
    this.userType = UserType.employee,
    this.gridLinesVisibility,
    this.headerLinesVisibility,
    this.clipBehaviour,
    this.footer,
    this.rowHeight,
    this.isEmpty = false,
  });

  @override
  Widget build(BuildContext context) {
    return HoverableCard(
      color: Get.theme.colorScheme.surface,
      clipBehavior: clipBehaviour ?? Clip.antiAlias,
      child: SfDataGridTheme(
        data: SfDataGridThemeData(
          headerColor: context.isDarkMode
              ? AppColors.darkHeaderColor
              : AppColors.lightHeaderColor,
          frozenPaneLineColor: Colors.transparent,
          gridLineColor: Get.theme.hintColor,
        ),
        child: SizedBox(
          height: isEmpty ? 100 : null,
          child: SfDataGrid(
            rowHeight: rowHeight ?? double.nan,
            footer: footer,
            allowEditing: true,
            allowColumnsResizing: true,
            onColumnResizeUpdate: onColumnResizeUpdate,
            columnWidthMode: columnWidthMode ??
                (context.isMobile
                    ? ColumnWidthMode.auto
                    : ColumnWidthMode.fill),
            columns: columns,
            controller: controller,
            frozenColumnsCount: frozenColumnsCount ?? 1,
            footerFrozenColumnsCount: footerFrozenColumnsCount,
            gridLinesVisibility:
                gridLinesVisibility ?? GridLinesVisibility.none,
            isScrollbarAlwaysShown: false,
            headerGridLinesVisibility:
                headerLinesVisibility ?? GridLinesVisibility.none,
            onCellTap: onCellTap == null
                ? null
                : (details) => onCellTap!(details.rowColumnIndex.rowIndex - 1),
            source: dataSource ??
                TableDataSource<T>(
                  data: data!,
                  cellBuilder: cellBuilder!,
                  columns: columns,
                  onEdit: onEdit,
                  onDelete: onDelete,
                  userType: userType,
                  onActivateDeactivate: onActivateDeactivate,
                  onClickDeleteOption: onClickDeleteOption,
                  onClickEditOption: onClickEditOption,
                  onTapSpeciman: openDocument,
                ),
          ),
        ),
      ),
    );
  }
}
