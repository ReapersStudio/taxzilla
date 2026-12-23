import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_dropdown.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

class JobsDataSource<T> extends DataGridSource {
  final List<T> data;

  final List<GridColumn> columns;
  final String? Function(T data, int index, String column) cellBuilder;
  final void Function(String id)? onTapEndAt;
  final void Function(String jobId, FilterUserData? employee)? onSelectEmployee;

  JobsDataSource({
    required this.data,
    required this.cellBuilder,
    required this.columns,
    this.onSelectEmployee,
    this.onTapEndAt,
  });

  @override
  List<DataGridRow> get rows => data
      .mapIndexed<DataGridRow>(
        (index, item) => DataGridRow(
          cells: [
            for (GridColumn col in columns)
              DataGridCell<String?>(
                columnName: col.columnName,
                value: cellBuilder(item, index, col.columnName) ?? '',
              ),
          ],
        ),
      )
      .toList();

  @override
  DataGridRowAdapter? buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>((dataGridCell) {
        switch (dataGridCell.columnName) {
          case 'assigned_to':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);

            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            String? assignedTo = data['assigned_to'];

            return EmployeesDropdown(
              selectedValue: assignedTo,
              onSelected: onSelectEmployee == null
                  ? (_) {}
                  : (val) => onSelectEmployee!(id, val),
            );

          case 'end_at':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            String date = data['date'];

            return InkWell(
              onTap: () => onTapEndAt == null ? null : onTapEndAt!(id),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: 8.horizontalPadding,
                  child: Text(
                    date,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Get.textTheme.bodySmall,
                  ),
                ),
              ),
            );

          default:
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Text(
                  dataGridCell.value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodySmall,
                ),
              ),
            );
        }
      }).toList(),
    );
  }

  Map<String, dynamic>? stringToJson(String data) {
    return data.isEmpty ? null : jsonDecode(data);
  }
}
