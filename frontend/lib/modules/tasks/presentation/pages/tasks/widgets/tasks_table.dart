import 'dart:convert';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_sort_by_types.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/tasks_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/tasks/widgets/tasks_data_source.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/tasks/widgets/tasks_table_header.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class TasksTable extends GetView<TasksController> {
  final bool showHeader;

  const TasksTable({super.key, this.showHeader = true});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingTasks.value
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
                  columns: getEnquiryColumns(
                    controller.isUpdatingColumnWidth.value
                        ? {}
                        : controller.columnWidths,
                    showHeader: showHeader,
                  ),
                  isEmpty: controller.tasks.isEmpty,
                  onCellTap: controller.openTaskDetails,
                  columnWidthMode: ColumnWidthMode.auto,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  dataSource: TasksDataSource(
                    data: controller.tasks,
                    cellBuilder: (task, index, column) {
                      switch (column) {
                        case 'task_no':
                          return task.taskId;

                        case 'task':
                          return task.name ?? '';

                        case 'date':
                          return task.dueAt.toDDMMMYYYYWithSpace;

                        case 'assigned_to':
                          return jsonEncode({
                            'id': task.id,
                            'assigned_to': task.assignedTo,
                          });

                        case 'report_to':
                          return jsonEncode({
                            'id': task.id,
                            'report_to': task.reportingTo,
                          });

                        case 'status':
                          return jsonEncode({
                            'id': task.id,
                            'status': task.status,
                          });

                        default:
                          return task.id;
                      }
                    },
                    columns: getEnquiryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths,
                      showHeader: showHeader,
                    ),
                    onTaskStatusChange: controller.onTaskStatusChange,
                  ),
                ),
    );
  }

  List<GridColumn> getEnquiryColumns(Map<String, double> widths,
          {bool showHeader = true}) =>
      [
        GridColumn(
          width: widths['task_no'] ?? double.nan,
          columnName: 'task_no',
          label: TasksTableHeader(
            type: TaskHeaderType.taskNo,
            sortType: TaskSortByTypes.taskId,
            showHeader: showHeader,
          ),
        ),
        GridColumn(
          width: widths['task'] ?? double.nan,
          columnName: 'task',
          label: TasksTableHeader(
            type: TaskHeaderType.task,
            sortType: TaskSortByTypes.taskName,
            showFilter: false,
            showHeader: showHeader,
          ),
        ),
        GridColumn(
          width: widths['date'] ?? double.nan,
          columnName: 'date',
          label: TasksTableHeader(
            type: TaskHeaderType.date,
            sortType: TaskSortByTypes.dueAt,
            showHeader: showHeader,
          ),
        ),
        GridColumn(
          width: widths['assigned_to'] ?? double.nan,
          columnName: 'assigned_to',
          label: TasksTableHeader(
            type: TaskHeaderType.assignedTo,
            sortType: TaskSortByTypes.assignedTo,
            showHeader: showHeader,
          ),
        ),
        GridColumn(
          width: widths['report_to'] ?? double.nan,
          columnName: 'report_to',
          label: TasksTableHeader(
            type: TaskHeaderType.reportTo,
            sortType: TaskSortByTypes.reportingTo,
            showHeader: showHeader,
          ),
        ),
        GridColumn(
          width: widths['status'] ?? double.nan,
          columnName: 'status',
          label: TasksTableHeader(
            type: TaskHeaderType.taskStatus,
            sortType: TaskSortByTypes.status,
            showHeader: showHeader,
          ),
        ),
      ];
}
