import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/states_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class StatesTable extends GetView<StatesController> {
  final DataGridController gridController = DataGridController();

  StatesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingStates.value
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
                  data: controller.states,
                  columns: getStateColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.states.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectState,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (state, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return state.name;
                      case 'country':
                        return state.country;
                      case 'active':
                        return jsonEncode({
                          'isActive': state.isActive ?? false,
                          'id': state.id
                        });

                      default:
                        return state.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getStateColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'State Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['country'] ?? double.nan,
          columnName: 'country',
          label: 'Country',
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
