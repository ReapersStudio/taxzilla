import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class VerticalsTable extends GetView<VerticalController> {
  const VerticalsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVerticals.value
          ? const Center(
              child: DataTableShimmer(),
            )
          : controller.isPermissionDenied.value
              ? const SingleChildScrollView(
                  child: Center(
                    child: NoPermissionMessage(),
                  ),
                )
              : DataTable(
                  data: controller.verticals,
                  isEmpty: controller.verticals.isEmpty,
                  columns: getVerticalColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectVertical,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (vertical, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return vertical.name;
                      case 'active':
                        return jsonEncode({
                          'isActive': vertical.isActive ?? false,
                          'id': vertical.id
                        });

                      default:
                        return vertical.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getVerticalColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Vertical Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['edit'] ?? double.nan,
          columnName: 'edit',
          label: 'Edit',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['active'] ?? double.nan,
          columnName: 'active',
          label: 'Active Status',
        ).toGridColumn(),
      ];
}
