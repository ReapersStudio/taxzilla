import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agents_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class AgentsTable extends GetView<AgentsController> {
  final DataGridController gridController = DataGridController();

  AgentsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAgents.value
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
                  data: controller.agentsData,
                  columns: getAgentColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.agentsData.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onCellTap: controller.openAgent,
                  userType: UserType.agent,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (agent, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'profile':
                        return jsonEncode({
                          'profile': agent.user?.profilePicture ?? '',
                          'name': agent.user?.name.fullName ?? '',
                        });

                      case 'email':
                        return agent.user?.email ?? '--';

                      case 'number':
                        return agent.user?.contactNumber?.number == null
                            ? '--'
                            : '+${agent.user?.contactNumber?.countryCode ?? ''} ${agent.user?.contactNumber?.number ?? ''}';

                      default:
                        return agent.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getAgentColumns(Map<String, double> widths) => [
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
          width: widths['number'] ?? double.nan,
          columnName: 'number',
          label: 'Mobile Number',
        ).toGridColumn(),
      ];
}
