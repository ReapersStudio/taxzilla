import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/pending_task_table.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class EmployeeOverviewLayout extends StatelessWidget {
  const EmployeeOverviewLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        8.vspace,
        // const EmployeeTasksChart(
        //   assigned: [
        //     14,
        //     17,
        //     13,
        //     12,
        //     15,
        //     7,
        //     2,
        //     12,
        //     15,
        //     4,
        //     16,
        //     9,
        //     11,
        //     13,
        //     12,
        //     11,
        //     14,
        //     12,
        //     8,
        //     16,
        //     7,
        //     14,
        //     11,
        //     15,
        //     6,
        //     13,
        //     19,
        //     10
        //   ],
        //   completed: [
        //     13,
        //     15,
        //     11,
        //     16,
        //     15,
        //     3,
        //     2,
        //     9,
        //     14,
        //     9,
        //     12,
        //     11,
        //     13,
        //     12,
        //     15,
        //     12,
        //     8,
        //     11,
        //     10,
        //     15,
        //     12,
        //     13,
        //     11,
        //     12,
        //     8,
        //     10,
        //     15,
        //     10
        //   ],
        // ),
        // 16.vspace,

        SectionTitle(title: 'Pending Jobs'),
        8.vspace,
        const PendingJobsTable(),
        16.vspace,
        // const TodayScheduleSection(),
        // 16.vspace,
        // const HeatmapView(),
      ],
    );
  }
}
