import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/clients_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class ClientsTable extends GetView<ClientsController> {
  final DataGridController gridController = DataGridController();

  ClientsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingClients.value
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
                  userType: UserType.client,
                  data: controller.clientsData,
                  isEmpty: controller.clientsData.isEmpty,
                  columns: getClientColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onCellTap: controller.openClient,
                  cellBuilder: (client, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'profile':
                        return jsonEncode({
                          'profile': client.user?.profilePicture ?? '',
                          'name': client.user?.name.fullName ?? '--',
                        });

                      case 'email':
                        return client.user?.email ?? '--';

                      case 'number':
                        return client.user?.contactNumber?.number == null
                            ? '--'
                            : '+${client.user?.contactNumber?.countryCode ?? ''} ${client.user?.contactNumber?.number ?? ''}';

                      default:
                        return client.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getClientColumns(Map<String, double> widths) => [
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
          label: 'E-Mail',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['number'] ?? double.nan,
          columnName: 'number',
          label: 'Mobile Number',
        ).toGridColumn(),
      ];
}
