import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class ServicesTable extends GetView<ServicesController> {
  const ServicesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingServices.value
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
                  data: controller.servicesData,
                  isEmpty: controller.servicesData.isEmpty,
                  columns: getServiceColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onCellTap: controller.openService,
                  cellBuilder: (service, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'name':
                        return service.name;

                      case 'vertical':
                        return service.vertical?.name;

                      case 'approval_status':
                        return jsonEncode({
                          'isApproved': service.isApproved == true,
                        });

                      default:
                        return service.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getServiceColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['vertical'] ?? double.nan,
          columnName: 'vertical',
          label: 'Vertical Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Service Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['approval_status'] ?? double.nan,
          columnName: 'approval_status',
          label: 'Approval Status',
        ).toGridColumn(),
      ];
}
