import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class EmployeesTable extends GetView<EmployeesController> {
  final DataGridController gridController = DataGridController();

  EmployeesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployees.value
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
                  data: controller.employeesData,
                  controller: gridController,
                  onCellTap: controller.openEmployee,
                  isEmpty: controller.employeesData.isEmpty,
                  columns: getEmployeeColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  cellBuilder: (employee, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'profile':
                        return jsonEncode({
                          'profile': employee.user?.profilePicture ?? '',
                          'name': employee.user?.name.fullName ?? '',
                        });

                      case 'email':
                        return employee.user?.email ?? '';

                      case 'phoneNumber':
                        return employee.user?.contactNumber?.countryCode !=
                                    null &&
                                employee.user?.contactNumber?.number != null
                            ? '+${employee.user?.contactNumber?.countryCode} ${employee.user?.contactNumber?.number}'
                            : '';
                      default:
                        return employee.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getEmployeeColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['profile'] ?? double.nan,
          columnName: 'profile',
          label: 'Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['email'] ?? double.nan,
          columnName: 'email',
          label: 'E-mail',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['phoneNumber'] ?? double.nan,
          columnName: 'phoneNumber',
          label: 'Phone Number',
        ).toGridColumn(),
      ];
}
