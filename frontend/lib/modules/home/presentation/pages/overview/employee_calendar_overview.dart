import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:taxzilla_app/modules/home/presentation/pages/overview/widgets/today_schedule_section.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class EmployeeCalendarOverview extends StatelessWidget {
  const EmployeeCalendarOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const TodayScheduleSection(),
        16.vspace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              title: 'This Month',
            ),
            8.vspace,
            HoverableCard(
              child: Padding(
                padding: 8.allPadding,
                child: SfCalendar(
                  view: CalendarView.month,
                ),
              ),
            ),
          ],
        )
      ],
    );
  }
}
