import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_document_status.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/name_with_pic.dart';

class OngoingTasksDataSource<T> extends DataGridSource {
  final List<T> data;

  final List<GridColumn> columns;
  final String? Function(T data, int index, String column) cellBuilder;
  final void Function(String id)? onTapDueDate;
  final void Function(String? status, String taskId)? onTaskStatusChange;
  final void Function(String? status, String taskId)? onTaskPaymentStatusChange;
  final void Function(String? status, String taskId)?
      onTaskDocumentStatusChange;
  final List<JobStatus> jobStatusList;

  OngoingTasksDataSource({
    required this.data,
    required this.cellBuilder,
    required this.columns,
    required this.onTaskStatusChange,
    required this.onTaskDocumentStatusChange,
    required this.onTaskPaymentStatusChange,
    this.onTapDueDate,
    this.jobStatusList = const [],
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
          case 'job_no':
            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Text(
                  dataGridCell.value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Get.textTheme.bodySmall
                      ?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            );

          case 'pro':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);

            if (data == null) return const Text('--');

            List<BaseUser>? assignedTo = data['assigned_to'] == null
                ? null
                : (data['assigned_to'] as List)
                    .map((e) => BaseUser.fromJson(e))
                    .toList();

            if (assignedTo.isNullOrEmpty()) return const Text('--');

            return Padding(
              padding: const EdgeInsets.all(4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: NameWithPicture(
                  name: assignedTo?[0].name,
                  profilePicture: assignedTo?[0].profilePicture,
                ),
              ),
            );

          case 'cro':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);

            if (data == null) return const Text('--');

            BaseUser? cro =
                data['cro'] == null ? null : BaseUser.fromJson(data['cro']);

            if (cro == null) return const Text('--');

            return Padding(
              padding: const EdgeInsets.all(4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: NameWithPicture(
                  name: cro.name,
                  profilePicture: cro.profilePicture,
                ),
              ),
            );

          case 'status':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];

            final JobStatus? status =
                jobStatusList.firstWhereOrNull((e) => e.name == data['status']);

            return ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                value: status?.name,
                menuMaxHeight: 300,
                icon: const SizedBox(),
                underline: const SizedBox(),
                dropdownColor: Get.theme.cardColor,
                hint: Padding(
                  padding: 8.allPadding,
                  child: const Text('--'),
                ),
                onChanged: onTaskStatusChange == null
                    ? null
                    : (val) => onTaskStatusChange!(val.toString(), id),
                items: jobStatusList.map(
                  (item) {
                    return DropdownMenuItem(
                      value: item.name,
                      child: Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: 4.allPadding,
                          child: SizedBox(
                            height: AppSizes.smallButton,
                            width: 120,
                            child: Chip(
                              side: BorderSide.none,
                              label: Text(
                                item.name,
                                style: Get.theme.textTheme.bodySmall
                                    ?.copyWith(color: Colors.black),
                              ),
                              color: WidgetStatePropertyAll(
                                Color(
                                  int.parse('0xFF${item.color}'),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            );

          case 'payment_status':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];

            final TaskPaymentStatus? status =
                (data['status'] as String?).toTaskPaymentStatus;

            return ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                value: status?.id,
                menuMaxHeight: 300,
                icon: const SizedBox(),
                underline: const SizedBox(),
                dropdownColor: Get.theme.cardColor,
                hint: Padding(
                  padding: 8.allPadding,
                  child: const Text('--'),
                ),
                onChanged: onTaskPaymentStatusChange == null
                    ? null
                    : (val) => onTaskPaymentStatusChange!(val.toString(), id),
                items: TaskPaymentStatus.values.map(
                  (item) {
                    return DropdownMenuItem(
                      value: item.id,
                      child: Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: 4.allPadding,
                          child: SizedBox(
                            height: AppSizes.smallButton,
                            width: 100,
                            child: Chip(
                              color: WidgetStatePropertyAll(item.color),
                              side: BorderSide.none,
                              label: Text(
                                item.name,
                                style: Get.theme.textTheme.bodySmall
                                    ?.copyWith(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            );

          case 'document_status':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];

            final TaskDocumentStatus? status =
                (data['status'] as String?).toTaskDocumentStatus;

            return ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                value: status?.id,
                menuMaxHeight: 300,
                icon: const SizedBox(),
                underline: const SizedBox(),
                dropdownColor: Get.theme.cardColor,
                hint: Padding(
                  padding: 8.allPadding,
                  child: const Text('--'),
                ),
                onChanged: onTaskDocumentStatusChange == null
                    ? null
                    : (val) => onTaskDocumentStatusChange!(val.toString(), id),
                items: TaskDocumentStatus.values.map(
                  (item) {
                    return DropdownMenuItem(
                      value: item.id,
                      child: Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: 4.allPadding,
                          child: SizedBox(
                            height: AppSizes.smallButton,
                            width: 100,
                            child: Chip(
                              side: BorderSide.none,
                              color: WidgetStatePropertyAll(item.color),
                              label: Text(
                                item.name,
                                style: Get.theme.textTheme.bodySmall
                                    ?.copyWith(color: Colors.black),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            );

          case 'due_at':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            String date = data['date'];

            return InkWell(
              onTap: () => onTapDueDate == null ? null : onTapDueDate!(id),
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
