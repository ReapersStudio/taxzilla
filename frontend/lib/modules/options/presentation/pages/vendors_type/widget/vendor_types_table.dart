import 'dart:convert';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class VendorTypesTable extends GetView<VendorTypesController> {
  const VendorTypesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVendorTypes.value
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
                  data: controller.vendorTypes,
                  columns: getVendorsTypeColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.vendorTypes.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectVendorType,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (vendorsType, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'type':
                        return vendorsType.name;
                      case 'active':
                        return jsonEncode({
                          'isActive': vendorsType.isActive ?? false,
                          'id': vendorsType.id
                        });

                      default:
                        return vendorsType.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getVendorsTypeColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['type'] ?? double.nan,
          columnName: 'type',
          label: 'Vendor Type',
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
