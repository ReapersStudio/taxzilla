import 'dart:convert';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_sort_by_types.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/header_type.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/enquiry_table_header.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/enquiry_data_source.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';

class EnquiriesTable extends GetView<EnquiriesController> {
  const EnquiriesTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEnquiries.value
          ? const Center(
              child: DataTableShimmer(),
            )
          : controller.isPermissionDenied.value
              ? const Center(
                  child: SingleChildScrollView(
                    child: NoPermissionMessage(),
                  ),
                )
              : DataTable(
                  columns: getEnquiryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths),
                  isEmpty: controller.enquiries.isEmpty,
                  onCellTap: controller.openEnquiry,
                  columnWidthMode: ColumnWidthMode.auto,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  dataSource: EnquiryDataSource(
                    data: controller.enquiries,
                    cellBuilder: (enquiry, index, column) {
                      switch (column) {
                        case 'ej_no':
                          return jsonEncode({
                            'id': enquiry.enquiryId,
                            'status': enquiry.status,
                          });

                        case 'enquired_on':
                          return enquiry.enquiredOn
                              ?.toLocal()
                              .toDDMMMYYYYWithSpace;

                        case 'agent':
                          return enquiry.account?.managedBy == 'agent'
                              ? (enquiry.agent?.name?.fullName ?? '')
                              : enquiry.account?.name;

                        case 'client':
                          return enquiry.serviceFor != null
                              ? '${enquiry.account?.name} / ${enquiry.serviceFor}'
                              : enquiry.account?.name;

                        case 'vertical':
                          return enquiry.service?.vertical?.name ?? '--';

                        case 'service':
                          return enquiry.serviceRemark != null
                              ? '${enquiry.service?.name} / ${enquiry.serviceRemark}'
                              : enquiry.service?.name;

                        case 'assigned_to':
                          return jsonEncode({
                            'id': enquiry.id,
                            'assigned_to': enquiry.assignedTo?.id,
                          });

                        case 'follow_up':
                          return jsonEncode({
                            'id': enquiry.id,
                            'date':
                                '${enquiry.followup?.toLocal().toDDMMMYYYYWithSpace}, ${enquiry.followup?.toLocal().toHrMin12HrWithPeriod}'
                          });

                        case 'status':
                          return jsonEncode({
                            'id': enquiry.id,
                            'status': enquiry.status,
                          });

                        default:
                          return enquiry.id;
                      }
                    },
                    columns: getEnquiryColumns(
                        controller.isUpdatingColumnWidth.value
                            ? {}
                            : controller.columnWidths),
                    onSelectEmployee: controller.onSelectEmployee,
                    onTapFollowUp: controller.selectFollowUpDate,
                    onEnquiryStatusChange: controller.onSelectEnquiryStatus,
                  ),
                ),
    );
  }

  List<GridColumn> getEnquiryColumns(Map<String, double> widths) => [
        GridColumn(
          width: widths['ej_no'] ?? double.nan,
          columnName: 'ej_no',
          label: const EnquiryTableHeader(
            type: HeaderType.ejNo,
            sortType: EnquirySortByTypes.enquiryId,
          ),
        ),
        GridColumn(
          width: widths['enquired_on'] ?? double.nan,
          columnName: 'enquired_on',
          label: const EnquiryTableHeader(
            type: HeaderType.enquiredOn,
          ),
        ),
        GridColumn(
          width: widths['agent'] ?? double.nan,
          columnName: 'agent',
          label: const EnquiryTableHeader(
            type: HeaderType.agent,
          ),
        ),
        GridColumn(
          width: widths['client'] ?? double.nan,
          columnName: 'client',
          label: const EnquiryTableHeader(
            sortType: EnquirySortByTypes.account,
            type: HeaderType.client,
          ),
        ),
        GridColumn(
          width: widths['vertical'] ?? double.nan,
          columnName: 'vertical',
          label: const EnquiryTableHeader(
            sortType: EnquirySortByTypes.vertical,
            type: HeaderType.vertical,
          ),
        ),
        GridColumn(
          width: widths['service'] ?? double.nan,
          columnName: 'service',
          label: const EnquiryTableHeader(
            sortType: EnquirySortByTypes.service,
            type: HeaderType.service,
          ),
        ),
        GridColumn(
          width: widths['assigned_to'] ?? double.nan,
          columnName: 'assigned_to',
          label: const EnquiryTableHeader(
            type: HeaderType.assignedTo,
          ),
        ),
        GridColumn(
          width: widths['follow_up'] ?? double.nan,
          columnName: 'follow_up',
          label: const EnquiryTableHeader(
            sortType: EnquirySortByTypes.followup,
            type: HeaderType.followUp,
          ),
        ),
        GridColumn(
          width: widths['status'] ?? double.nan,
          columnName: 'status',
          label: const EnquiryTableHeader(
            type: HeaderType.status,
          ),
        ),
      ];
}
