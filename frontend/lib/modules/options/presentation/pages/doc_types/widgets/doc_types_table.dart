import 'dart:convert';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class DocTypesTable extends GetView<DocTypesController> {
  const DocTypesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingDocTypes.value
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
                  data: controller.docTypes,
                  columns: getDocsTypeColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.docTypes.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectDocType,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  openDocument: controller.openDocument,
                  cellBuilder: (docType, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();

                      case 'type':
                        return docType.name;

                      case 'speciman':
                        return docType.specimen;

                      case 'active':
                        return jsonEncode({
                          'isActive': docType.isActive ?? false,
                          'id': docType.id
                        });

                      default:
                        return docType.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getDocsTypeColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['type'] ?? double.nan,
          columnName: 'type',
          label: 'Doc Type',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['speciman'] ?? double.nan,
          columnName: 'speciman',
          label: 'Speciman',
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
