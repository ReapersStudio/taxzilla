import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_dropdown.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class EnquiryDataSource<T> extends DataGridSource {
  final List<T> data;

  final List<GridColumn> columns;
  final String? Function(T data, int index, String column) cellBuilder;
  final void Function(String id)? onTapFollowUp;
  final void Function(String enquiryId, FilterUserData? employee)?
      onSelectEmployee;
  final void Function(String? id, String enquiryId)? onEnquiryStatusChange;

  EnquiryDataSource({
    required this.data,
    required this.cellBuilder,
    required this.columns,
    this.onSelectEmployee,
    this.onEnquiryStatusChange,
    this.onTapFollowUp,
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
          case 'ej_no':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            final EnquiryStatus? status =
                (data['status'] as String?).toEnquiryStatus;

            return Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: 8.horizontalPadding,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    status == EnquiryStatus.overdue
                        ? Icon(
                            Icons.warning_rounded,
                            color: Get.theme.colorScheme.error,
                            size: 16,
                          )
                        : 16.hspace,
                    4.hspace,
                    Text(
                      id,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.bodySmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
            );

          case 'assigned_to':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);

            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            String? assignedTo = data['assigned_to'];

            return EmployeesDropdown(
              roles: [UserRole.admin, UserRole.cro],
              selectedValue: assignedTo,
              onSelected: onSelectEmployee == null
                  ? (_) {}
                  : (val) => onSelectEmployee!(id, val),
            );

          case 'status':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            final EnquiryStatus? status =
                (data['status'] as String?).toEnquiryStatus;

            final EnquiryStatus? selectedStatus =
                status == EnquiryStatus.overdue
                    ? EnquiryStatus.pending
                    : status;

            return ButtonTheme(
              alignedDropdown: true,
              child: DropdownButton(
                value: selectedStatus?.id,
                menuMaxHeight: 300,
                icon: const SizedBox(),
                underline: const SizedBox(),
                dropdownColor: Get.theme.cardColor,
                hint: Padding(
                  padding: 8.allPadding,
                  child: const Text('--'),
                ),
                onChanged: onEnquiryStatusChange == null
                    ? null
                    : (val) {
                        final status = (val as String?).toEnquiryStatus;
                        if (status == selectedStatus) return;

                        if (status == EnquiryStatus.overdue) {
                          return Get.context?.showError(
                              'You cannot change Enquiry status to Overdue');
                        }

                        onEnquiryStatusChange!(val.toString(), id);
                      },
                items: enquiryStatusList.map(
                  (item) {
                    return DropdownMenuItem(
                      value: item.id,
                      child: Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Container(
                            height: AppSizes.smallButton,
                            width: 108,
                            decoration: BoxDecoration(
                              color: item.color,
                              borderRadius:
                                  AppSizes.button.allCircularBorderRadius,
                            ),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    4.hspace,
                                    SvgPicture.asset(
                                      item.icon,
                                      fit: BoxFit.contain,
                                      height: 16,
                                      width: 16,
                                    ),
                                    4.hspace,
                                    Expanded(
                                      child: Text(
                                        item.name,
                                        style: Get.theme.textTheme.labelMedium
                                            ?.copyWith(color: Colors.black),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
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

          case 'follow_up':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String id = data['id'];
            String date = data['date'];

            return InkWell(
              onTap: () => onTapFollowUp == null ? null : onTapFollowUp!(id),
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
                child: Tooltip(
                  message: dataGridCell.value,
                  child: Text(
                    dataGridCell.value,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Get.textTheme.bodySmall,
                  ),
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
