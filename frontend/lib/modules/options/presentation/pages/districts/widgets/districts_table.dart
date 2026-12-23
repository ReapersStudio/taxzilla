import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/districts_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class DistrictsTable extends GetView<DistrictsController> {
  final DataGridController gridController = DataGridController();

  DistrictsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDistricts.value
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
                  data: controller.districts,
                  columns: getDistrictColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.districts.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectDistrict,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (district, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return district.name;
                      case 'state':
                        return district.state;
                      case 'active':
                        return jsonEncode({
                          'isActive': district.isActive ?? false,
                          'id': district.id
                        });

                      default:
                        return district.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getDistrictColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'District Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['state'] ?? double.nan,
          columnName: 'state',
          label: 'State',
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
