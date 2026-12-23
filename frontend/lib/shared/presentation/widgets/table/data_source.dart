import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:uicons/uicons.dart';

class TableDataSource<T> extends DataGridSource {
  final List<T> data;

  final List<GridColumn> columns;
  final String? Function(T data, int index, String column) cellBuilder;
  final void Function(String id)? onEdit;
  final void Function(String id)? onDelete;
  final void Function(String id)? onTapSpeciman;
  final void Function(String id)? onActivateDeactivate;
  final void Function(String id)? onClickEditOption;
  final void Function(String id)? onClickDeleteOption;
  // For Profile
  final UserType userType;

  TableDataSource({
    required this.data,
    required this.cellBuilder,
    required this.columns,
    this.onEdit,
    this.onDelete,
    this.onTapSpeciman,
    this.onActivateDeactivate,
    this.onClickDeleteOption,
    this.onClickEditOption,
    this.userType = UserType.employee,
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
          case 'edit':
            return Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed:
                    onEdit == null ? null : () => onEdit!(dataGridCell.value),
                icon: Icon(
                  UIcons.regularRounded.pencil,
                  size: 16,
                ),
              ),
            );

          case 'delete':
            return Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: onDelete == null
                    ? null
                    : () => onDelete!(dataGridCell.value),
                icon: Icon(
                  UIcons.regularRounded.trash,
                  size: 16,
                ),
              ),
            );

          case 'profile':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            String profile = data['profile'] as String? ?? '';
            String name = data['name'] as String? ?? '';

            return Padding(
              padding: const EdgeInsets.all(4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    ProfilePicture.small(
                      image: profile,
                      userType: userType,
                    ),
                    8.hspace,
                    Text(
                      name,
                      style: Get.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            );

          case 'favIcon':
            return Padding(
              padding: const EdgeInsets.all(4),
              child: Align(
                alignment: Alignment.centerLeft,
                child: ClipRRect(
                    borderRadius: 32.circularBorderRadius,
                    child: ProfilePicture(
                      image: dataGridCell.value,
                      icon: AppAssets.worldIcon,
                      radius: 20,
                    )),
              ),
            );

          case 'active':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);

            return Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: onActivateDeactivate == null ||
                        (dataGridCell.value as String).isEmpty
                    ? null
                    : () => onActivateDeactivate!(
                        data == null ? dataGridCell.value : data['id']),
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    data?['isActive'] == true
                        ? AppColors.primaryColor
                        : AppColors.errorColor,
                  ),
                ),
                child: Text(
                  data?['isActive'] == true ? 'Active' : 'Deactivated',
                  style: Get.theme.textTheme.labelMedium
                      ?.copyWith(color: Colors.white),
                ),
              ),
            );

          case 'status':
            final status = (dataGridCell.value as String?).toEnquiryStatus;

            return Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 100,
                child: TextButton(
                  onPressed: null,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      status?.color,
                    ),
                  ),
                  child: Text(
                    status?.name ?? '',
                    style: Get.theme.textTheme.labelMedium
                        ?.copyWith(color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );

          case 'approval_status':
            final Map<String, dynamic>? data = stringToJson(dataGridCell.value);
            if (data == null) {
              return const SizedBox();
            }

            bool isApproved = data['isApproved'] as bool? ?? false;

            return Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 160,
                child: TextButton(
                  onPressed: null,
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      isApproved
                          ? AppColors.primaryColor
                          : AppColors.errorColor,
                    ),
                  ),
                  child: Text(
                    isApproved ? 'Approved' : 'Not Approved',
                    style: Get.theme.textTheme.labelMedium
                        ?.copyWith(color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          case 'options':
            return PopupMenuButton<String>(
              itemBuilder: (context) {
                return <PopupMenuEntry<String>>[
                  PopupMenuItem(
                    onTap: onClickEditOption == null
                        ? null
                        : () => onClickEditOption!(dataGridCell.value),
                    child: Row(
                      children: [
                        Icon(UIcons.regularRounded.edit),
                        4.hspace,
                        const Text('Edit'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    onTap: onClickDeleteOption == null
                        ? null
                        : () => onClickDeleteOption!(dataGridCell.value),
                    child: Row(
                      children: [
                        Icon(UIcons.regularRounded.trash),
                        4.hspace,
                        const Text('Delete'),
                      ],
                    ),
                  ),
                ];
              },
            );

          case 'speciman':
            final speciman = dataGridCell.value?.toString() ?? '';

            return Align(
              alignment: Alignment.centerLeft,
              child: speciman.isEmpty
                  ? const Text('--')
                  : InkWell(
                      onTap: onTapSpeciman == null
                          ? null
                          : () => onTapSpeciman!(dataGridCell.value),
                      child: Padding(
                        padding: 4.allPadding,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              UIcons.regularRounded.document,
                              size: 16,
                            ),
                            4.hspace,
                            const Text('View'),
                          ],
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
