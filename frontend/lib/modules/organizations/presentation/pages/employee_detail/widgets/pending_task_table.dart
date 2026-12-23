import 'dart:convert';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide DataTable;
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/custom_ongoing_header.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/ongoing_tasks_data_source.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_sort_by_types.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:ui_kit/shimmer/table/data_table_shimmer.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';

class PendingJobsTable extends GetView<EmployeeController> {
  final bool showHeader;
  final List<JobHeaderType> headers;

  const PendingJobsTable({
    super.key,
    this.showHeader = true,
    this.headers = const [
      JobHeaderType.agent,
      JobHeaderType.assignedTo,
      JobHeaderType.client,
      JobHeaderType.createdAt,
      JobHeaderType.cro,
      JobHeaderType.dueDate,
      JobHeaderType.documentStatus,
      JobHeaderType.jobNo,
      JobHeaderType.paymentStatus,
      JobHeaderType.pro,
      JobHeaderType.service,
      JobHeaderType.status,
      JobHeaderType.vertical,
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJobs.value
          ? const Center(
              child: DataTableShimmer(),
            )
          : controller.jobs.isEmpty
              ? const Center(
                  child: NoContentMessage(
                    title: 'Jobs Not found',
                    message: 'You don\'t have any ongoing jobs right now..',
                    showBackButton: false,
                  ),
                )
              : DataTable(
                  columns: getEnquiryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths,
                      showHeader: showHeader),
                  onCellTap: controller.openJobDetails,
                  columnWidthMode: ColumnWidthMode.auto,
                  onColumnResizeUpdate: controller.onColumnResizeUpdate,
                  isEmpty: controller.jobs.isEmpty,
                  dataSource: OngoingTasksDataSource(
                    data: controller.jobs,
                    cellBuilder: (job, index, column) {
                      switch (column) {
                        case 'job_no' || 'past_job_no':
                          return job.jobId;

                        case 'due_date':
                          return job.dueAt.toDDMMMYYYYWithSpace;

                        case 'createdAt':
                          return job.createdAt.toDDMMMYYYYWithSpace;

                        case 'agent':
                          return job.account?.managedBy == 'agent'
                              ? (job.agent?.name?.fullName ?? '--')
                              : job.account?.name;

                        case 'client':
                          return job.serviceFor != null
                              ? '${job.account?.name} / ${job.serviceFor} '
                              : job.account?.name;

                        case 'vertical':
                          return job.service?.vertical?.name ?? '--';

                        case 'service':
                          return job.service?.name ?? '--';

                        case 'cro':
                          return jsonEncode({
                            'id': job.id,
                            'cro': job.cro?.toJson(),
                          });

                        case 'pro':
                          return jsonEncode({
                            'id': job.id,
                            'assigned_to': job.assignedTo,
                          });

                        case 'cancel_info':
                          return job.cancelInfo?.isCancelled == true
                              ? 'Cancelled'
                              : '--';

                        case 'recur_status':
                          return job.canRecur == true ? 'Created' : 'Pending';

                        case 'status':
                          return jsonEncode({
                            'id': job.id,
                            'status': job.status,
                          });

                        case 'payment_status':
                          return jsonEncode({
                            'id': job.id,
                            'status': job.paymentStatus,
                          });

                        case 'document_status':
                          return jsonEncode({
                            'id': job.id,
                            'status': job.documentStatus,
                          });

                        case 'next_occurrence':
                          return job.nextOccurrence?.toDDMMMYYYYWithSpace ??
                              '--';

                        case 'next_occurrence_due_at':
                          return job
                                  .nextOccurrenceDueAt?.toDDMMMYYYYWithSpace ??
                              '--';

                        case 'can_recur':
                          return job.canRecur == true ? 'True' : 'False';

                        case 'is_cancelled':
                          return job.cancelInfo?.isCancelled == true
                              ? 'Yes'
                              : 'No';

                        default:
                          return job.id;
                      }
                    },
                    columns: getEnquiryColumns(
                      controller.isUpdatingColumnWidth.value
                          ? {}
                          : controller.columnWidths,
                      showHeader: showHeader,
                    ),
                    onTaskStatusChange: null,
                    onTaskDocumentStatusChange: null,
                    onTaskPaymentStatusChange: null,
                  ),
                ),
    );
  }

  List<GridColumn> getEnquiryColumns(Map<String, double> widths,
          {bool showHeader = true}) =>
      [
        if (headers.contains(JobHeaderType.jobNo))
          GridColumn(
            width: widths['job_no'] ?? double.nan,
            columnName: 'job_no',
            label: CustomOngoingHeader(
              type: JobHeaderType.jobNo,
              showHeader: showHeader,
              sortByType: JobSortByType.job,
            ),
          ),
        if (headers.contains(JobHeaderType.createdAt))
          GridColumn(
            width: widths['createdAt'] ?? double.nan,
            columnName: 'createdAt',
            label: CustomOngoingHeader(
              sortByType: JobSortByType.createdAt,
              type: JobHeaderType.createdAt,
              showHeader: showHeader,
              showFilter: false,
            ),
          ),
        if (headers.contains(JobHeaderType.nextOccurrence))
          GridColumn(
            width: widths['next_occurrence'] ?? double.nan,
            columnName: 'next_occurrence',
            label: CustomOngoingHeader(
              type: JobHeaderType.nextOccurrence,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.agent))
          GridColumn(
            width: widths['agent'] ?? double.nan,
            columnName: 'agent',
            label: CustomOngoingHeader(
              type: JobHeaderType.agent,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.client))
          GridColumn(
            width: widths['client'] ?? double.nan,
            columnName: 'client',
            label: CustomOngoingHeader(
              type: JobHeaderType.client,
              sortByType: JobSortByType.account,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.vertical))
          GridColumn(
            width: widths['vertical'] ?? double.nan,
            columnName: 'vertical',
            label: CustomOngoingHeader(
              type: JobHeaderType.vertical,
              sortByType: JobSortByType.vertical,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.service))
          GridColumn(
            width: widths['service'] ?? double.nan,
            columnName: 'service',
            label: CustomOngoingHeader(
              type: JobHeaderType.service,
              sortByType: JobSortByType.service,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.nextOccurrenceDueAt))
          GridColumn(
            width: widths['next_occurrence_due_at'] ?? double.nan,
            columnName: 'next_occurrence_due_at',
            label: CustomOngoingHeader(
              type: JobHeaderType.nextOccurrenceDueAt,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.cancelReason))
          GridColumn(
            width: widths[JobHeaderType.cancelReason.id] ?? double.nan,
            columnName: JobHeaderType.cancelReason.id,
            label: const CustomOngoingHeader(
              type: JobHeaderType.cancelReason,
              showHeader: false,
            ),
          ),
        if (headers.contains(JobHeaderType.canRecur))
          GridColumn(
            width: widths['can_recur'] ?? double.nan,
            columnName: 'can_recur',
            label: const CustomOngoingHeader(
              type: JobHeaderType.canRecur,
              showHeader: false,
            ),
          ),
        if (headers.contains(JobHeaderType.cro))
          GridColumn(
            width: widths['cro'] ?? double.nan,
            columnName: 'cro',
            label: CustomOngoingHeader(
              type: JobHeaderType.cro,
              sortByType: JobSortByType.cro,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.pro))
          GridColumn(
            width: widths['pro'] ?? double.nan,
            columnName: 'pro',
            label: CustomOngoingHeader(
              type: JobHeaderType.pro,
              sortByType: JobSortByType.assignTo,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.recurStatus))
          GridColumn(
            width: widths[JobHeaderType.recurStatus.id] ?? double.nan,
            columnName: JobHeaderType.recurStatus.id,
            label: const CustomOngoingHeader(
              type: JobHeaderType.recurStatus,
              showHeader: false,
            ),
          ),
        if (headers.contains(JobHeaderType.status))
          GridColumn(
            width: widths['status'] ?? double.nan,
            columnName: 'status',
            label: CustomOngoingHeader(
              type: JobHeaderType.status,
              sortByType: JobSortByType.status,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.paymentStatus))
          GridColumn(
            width: widths['payment_status'] ?? double.nan,
            columnName: 'payment_status',
            label: CustomOngoingHeader(
              type: JobHeaderType.paymentStatus,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.documentStatus))
          GridColumn(
            width: widths['document_status'] ?? double.nan,
            columnName: 'document_status',
            label: CustomOngoingHeader(
              type: JobHeaderType.documentStatus,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.dueDate))
          GridColumn(
            width: widths[JobHeaderType.dueDate.id] ?? double.nan,
            columnName: JobHeaderType.dueDate.id,
            label: CustomOngoingHeader(
              sortByType: JobSortByType.dueAt,
              type: JobHeaderType.dueDate,
              showHeader: showHeader,
            ),
          ),
        if (headers.contains(JobHeaderType.cancelInfo))
          GridColumn(
            width: widths['cancel_info'] ?? double.nan,
            columnName: 'cancel_info',
            label: const CustomOngoingHeader(
              type: JobHeaderType.cancelInfo,
              showHeader: false,
            ),
          ),
      ];
}
