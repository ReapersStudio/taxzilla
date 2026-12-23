import 'dart:convert';
import 'package:flutter/material.dart' hide DataTable;
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class VendorsTable extends GetView<VendorsController> {
  const VendorsTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingVendors.value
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
                  userType: UserType.vendor,
                  data: controller.vendorsData,
                  isEmpty: controller.vendorsData.isEmpty,
                  columns: getVendorsColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onCellTap: controller.openVendor,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (vendor, index, column) {
                    switch (column) {
                      case 'sno':
                        return controller.getIndexValue(index + 1);

                      case 'profile':
                        return jsonEncode({
                          'profile': vendor.user?.profilePicture ?? '',
                          'name': vendor.user?.name.fullName ?? '',
                        });

                      case 'type':
                        return vendor.vendorTypes.isNullOrEmpty()
                            ? '--'
                            : vendor.vendorTypes!
                                .map((e) => e.name)
                                .toList()
                                .join(',');

                      case 'email':
                        return vendor.user?.email ?? '--';

                      case 'number':
                        return vendor.user?.contactNumber?.number == null
                            ? ''
                            : '+${vendor.user?.contactNumber?.countryCode ?? ''} ${vendor.user?.contactNumber?.number ?? ''}';

                      case 'active':
                        return jsonEncode({
                          'isActive': vendor.isActive ?? false,
                          'id': vendor.id
                        });

                      default:
                        return vendor.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getVendorsColumns(Map<String, double> widths) => [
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
          width: widths['type'] ?? double.nan,
          columnName: 'type',
          label: 'Vendor Type',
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
        DataGridColumn(
          width: widths['active'] ?? double.nan,
          columnName: 'active',
          label: 'Active Status',
        ).toGridColumn(),
      ];
}
