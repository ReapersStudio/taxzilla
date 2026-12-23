import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class DesignationsTable extends GetView<DesignationsController> {
  final DataGridController gridController = DataGridController();

  DesignationsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDesignations.value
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
                  data: controller.designations,
                  columns: getCountryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.designations.isEmpty,
                  onCellTap: controller.openDesignation,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectDesignation,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (designation, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return designation.name;
                      case 'totalEmployees':
                        return designation.totalEmployees?.toString() ?? '0';
                      case 'active':
                        return jsonEncode({
                          'isActive': designation.isActive ?? false,
                          'id': designation.id
                        });

                      default:
                        return designation.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getCountryColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Designation Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['totalEmployees'] ?? double.nan,
          columnName: 'totalEmployees',
          label: 'Total Employees',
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
