import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_controller.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class CountriesTable extends GetView<CountriesController> {
  const CountriesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingCountries.value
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
                  data: controller.countries,
                  columns: getCountryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.countries.isEmpty,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  onEdit: controller.selectCountry,
                  onActivateDeactivate: controller.onActivateDeactivate,
                  cellBuilder: (country, index, column) {
                    switch (column) {
                      case 'sno':
                        return (index + 1).toString();
                      case 'name':
                        return country.name;
                      case 'shortName':
                        return country.shortName;
                      case 'code':
                        return (country.code ?? '-').toString();
                      case 'active':
                        return jsonEncode({
                          'isActive': country.isActive ?? false,
                          'id': country.id
                        });

                      default:
                        return country.id;
                    }
                  },
                ),
    );
  }

  List<GridColumn> getCountryColumns(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['name'] ?? double.nan,
          columnName: 'name',
          label: 'Country Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['shortName'] ?? double.nan,
          columnName: 'shortName',
          label: 'Short Name',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['code'] ?? double.nan,
          columnName: 'code',
          label: 'Country Code',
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
