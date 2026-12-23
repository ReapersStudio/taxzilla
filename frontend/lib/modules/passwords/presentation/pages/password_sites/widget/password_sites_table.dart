import 'dart:convert';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class PasswordSitesTable extends GetView<PasswordSitesController> {
  const PasswordSitesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingPasswordSites.value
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
                  data: controller.passwordSites,
                  isEmpty: controller.passwordSites.isEmpty,
                  columns: getVendorsTypeColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectPasswordSite,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (passwordSite, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();

                      case 'favIcon':
                        return passwordSite.favIcon;

                      case 'type':
                        return passwordSite.title;

                      case 'url':
                        return passwordSite.url;

                      case 'expiresInDays':
                        return passwordSite.expiresInDays?.toString() ?? '';

                      case 'active':
                        return jsonEncode({
                          'isActive': passwordSite.isActive ?? false,
                          'id': passwordSite.id
                        });

                      default:
                        return passwordSite.id;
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
          width: widths['favIcon'] ?? double.nan,
          columnName: 'favIcon',
          label: 'Image',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['type'] ?? double.nan,
          columnName: 'type',
          label: 'Title',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['url'] ?? double.nan,
          columnName: 'url',
          label: 'Url',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['expiresInDays'] ?? double.nan,
          columnName: 'expiresInDays',
          label: 'Expires in Days',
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
