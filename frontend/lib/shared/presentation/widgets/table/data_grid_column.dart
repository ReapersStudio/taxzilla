import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';

class DataGridColumn {
  final String columnName;
  final String label;
  final double width;
  DataGridColumn(
      {required this.columnName, required this.label, this.width = double.nan});

  GridColumn toGridColumn() => GridColumn(
        width: width,
        columnName: columnName,
        label: Container(
          alignment: Alignment.centerLeft,
          padding: 8.allPadding,
          child: Text(
            label,
            style: Get.theme.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      );
}
