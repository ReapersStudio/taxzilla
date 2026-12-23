import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

class TasksDataSource extends DataGridSource {
  TasksDataSource({
    required List<Task> tasks,
  }) {
    _categories = tasks
        .map<DataGridRow>(
          (e) => DataGridRow(
            cells: [
              DataGridCell<String?>(
                  columnName: 'assignedTo', value: e.assignedTo),
              DataGridCell<String?>(columnName: 'task', value: e.task),
              DataGridCell<String?>(columnName: 'priority', value: e.priority),
              DataGridCell<String?>(columnName: 'status', value: e.status),
            ],
          ),
        )
        .toList();
  }

  List<DataGridRow> _categories = [];

  @override
  List<DataGridRow> get rows => _categories;

  @override
  DataGridRowAdapter? buildRow(DataGridRow row) {
    return DataGridRowAdapter(
      cells: row.getCells().map<Widget>((dataGridCell) {
        switch (dataGridCell.columnName) {
          case 'assignedTo':
            return Padding(
              padding: 8.allPadding,
              child: const CircleAvatar(
                radius: 16,
                foregroundImage: AssetImage(
                  AppAssets.userAvatar,
                ),
              ),
            );
          case 'task':
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Text(dataGridCell.value),
              ),
            );
          case 'priority':
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Text(dataGridCell.value),
              ),
            );
          case 'status':
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Text(dataGridCell.value),
              ),
            );

          default:
            return Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.all(16.0),
              child: Text(dataGridCell.value.toString()),
            );
        }
      }).toList(),
    );
  }
}

class Task {
  final String assignedTo;
  final String task;
  final String priority;
  final String status;

  const Task({
    required this.assignedTo,
    required this.task,
    required this.priority,
    required this.status,
  });
}
