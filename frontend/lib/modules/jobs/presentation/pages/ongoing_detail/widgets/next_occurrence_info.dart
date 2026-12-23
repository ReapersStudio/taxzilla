/*
 * Copyright (c) 2025.
 */

import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/status/occurrence_layout.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class NextOccurrenceInfo extends StatelessWidget {
  final RepeatType repeatType;
  final Job? job;
  final bool isFetching;
  final TextFieldState nextOccurrenceDateState;
  final Function() onSelectNextOccurrenceDate;
  final TextFieldState nextOccurrenceDueDateState;
  final Function() onSelectNextOccurrenceDueDate;
  final Function(bool) onchangeCanRecur;

  const NextOccurrenceInfo({
    super.key,
    required this.repeatType,
    required this.job,
    required this.isFetching,
    required this.nextOccurrenceDateState,
    required this.onSelectNextOccurrenceDate,
    required this.nextOccurrenceDueDateState,
    required this.onSelectNextOccurrenceDueDate,
    required this.onchangeCanRecur,
  });

  @override
  Widget build(BuildContext context) {
    return Section(title: 'Next Occurrence Info', children: [
      OccurrenceLayout(
        repeatType: repeatType,
        job: job,
        isFetching: isFetching,
        nextOccurrenceDateState: nextOccurrenceDateState,
        onSelectNextOccurrenceDate: onSelectNextOccurrenceDate,
        nextOccurrenceDueDateState: nextOccurrenceDueDateState,
        onSelectNextOccurrenceDueDate: onSelectNextOccurrenceDueDate,
        onChangeCanRecur: onchangeCanRecur,
      )
    ]);
  }
}
