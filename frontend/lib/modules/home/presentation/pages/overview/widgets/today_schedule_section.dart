import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class TodayScheduleSection extends StatelessWidget {
  const TodayScheduleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: 'Today\'s Schedule',
        ),
        8.vspace,
        HoverableCard(
          child: Padding(
            padding: 8.allPadding,
            child: SfCalendar(
              view: CalendarView.timelineDay,
              headerHeight: 0,
            ),
          ),
        ),
      ],
    );
  }
}
