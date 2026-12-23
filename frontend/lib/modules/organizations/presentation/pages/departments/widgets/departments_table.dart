import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/departments_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class DepartmentsTable extends GetView<DepartmentsController> {
  final DataGridController gridController = DataGridController();

  DepartmentsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDepartments.value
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
                  data: controller.departments,
                  columns: getDepartmentColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.departments.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectDepartment,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (department, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return department.name;
                      case 'code':
                        return department.code;
                      case 'totalEmployees':
                        return department.totalEmployees?.toString() ?? '0';
                      case 'active':
                        return jsonEncode({
                          'isActive': department.isActive ?? false,
                          'id': department.id
                        });

                      default:
                        return department.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getDepartmentColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Department Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['code'] ?? double.nan,
          columnName: 'code',
          label: 'Code',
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
