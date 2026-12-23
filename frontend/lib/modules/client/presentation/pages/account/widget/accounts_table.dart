import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class AccountsTable extends GetView<AccountsController> {
  final DataGridController gridController = DataGridController();
  final bool isFromDocuments;

  AccountsTable({super.key, this.isFromDocuments = false});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAccounts.value
          ? const Center(
              child: DataTableShimmer(),
            )
          : controller.isPermissionDenied.value
              ? const SingleChildScrollView(
                  child: Center(child: NoPermissionMessage()),
                )
              : DataTable(
                  userType: UserType.client,
                  data: controller.accountsData,
                  isEmpty: controller.accountsData.isEmpty,
                  columns: getAccountColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onCellTap: (rowIndex) =>
                      controller.openAccount(rowIndex, isFromDocuments),
                  cellBuilder: (account, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'profile':
                        return jsonEncode({
                          'profile': account.picture ?? '',
                          'name': account.name ?? '',
                        });

                      case 'email':
                        return account.primaryEmail ?? '--';

                      case 'number':
                        return account.contactNumbers.isNullOrEmpty()
                            ? '--'
                            : '+${account.contactNumbers![0].countryCode ?? ''} ${account.contactNumbers![0].number ?? ''}';

                      case 'industry':
                        return account.industry?.name ?? '--';

                      case 'sub_industry':
                        return account.subIndustry?.name ?? '--';

                      default:
                        return account.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getAccountColumns(Map<String, double> widths) => [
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
        DataGridColumn(
          width: widths['industry'] ?? double.nan,
          columnName: 'industry',
          label: 'Industry',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['sub_industry'] ?? double.nan,
          columnName: 'sub_industry',
          label: 'Sub Industry',
        ).toGridColumn(),
      ];
}
