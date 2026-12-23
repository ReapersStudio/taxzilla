import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class IndustriesTable extends GetView<IndustriesController> {
  const IndustriesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingIndustries.value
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
                  data: controller.industries,
                  columns: getIndustryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.industries.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectIndustry,
                  onCellTap: controller.openIndustry,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (industry, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return industry.name;
                      case 'active':
                        return jsonEncode({
                          'isActive': industry.isActive ?? false,
                          'id': industry.id
                        });

                      default:
                        return industry.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getIndustryColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Industry Name',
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
