import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/overview/employee_calendar_overview.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/overview/employee_tasks_overview.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:ui_kit/ui_kit.dart';

class OverviewPage extends StatelessWidget {
  const OverviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: ResponsiveView(
            desktop: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  flex: 7,
                  child: EmployeeTasksOverview(),
                ),
                16.hspace,
                const Expanded(
                  flex: 3,
                  child: EmployeeCalendarOverview(),
                ),
              ],
            ),
            mobile: Column(
              children: [
                const EmployeeTasksOverview(),
                8.vspace,
                const EmployeeCalendarOverview(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
