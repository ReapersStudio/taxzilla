import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_switch.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class OccurrenceLayout extends StatelessWidget {
  final RepeatType repeatType;
  final Job? job;
  final bool isFetching;
  final TextFieldState nextOccurrenceDateState;
  final Function() onSelectNextOccurrenceDate;
  final TextFieldState nextOccurrenceDueDateState;
  final Function() onSelectNextOccurrenceDueDate;
  final Function(bool) onChangeCanRecur;

  const OccurrenceLayout({
    super.key,
    required this.repeatType,
    required this.job,
    required this.isFetching,
    required this.nextOccurrenceDateState,
    required this.onSelectNextOccurrenceDate,
    required this.nextOccurrenceDueDateState,
    required this.onSelectNextOccurrenceDueDate,
    required this.onChangeCanRecur,
  });

  @override
  Widget build(BuildContext context) {
    final canRecur = job?.canRecur;
    final isRecurred = job?.isRecurred;
    return isFetching
        ? const Center(child: CircularProgressIndicator.adaptive())
        : Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (repeatType == RepeatType.once) ...[
                const NoticeBadge(
                  message: 'This Job Service is a One-Time Job.',
                ),
              ] else ...[
                CustomSwitch(
                  value: canRecur ?? false,
                  onChangedValue: onChangeCanRecur,
                  labelText: 'Can Recur',
                ),
                if (canRecur != true) ...[
                  const NoticeBadge(
                    message: 'Recurrence for this Job was disabled.',
                  ),
                ],
                if (isRecurred == true) ...[
                  const NoticeBadge(
                    message: 'Recurrence Job for this Job was already created.',
                  ),
                  // TODO: Show recurred Job.
                ],
                if (canRecur == true) ...[
                  LabeledTextField(
                    labelName: repeatType == RepeatType.renewal
                        ? 'Next Renewal Start Date'
                        : 'Next Occurrence Start Date',
                    fieldHintText: repeatType == RepeatType.renewal
                        ? 'Select Next Renewal Start Date'
                        : 'Select Next Occurrence Start Date',
                    textFieldState: nextOccurrenceDateState,
                    onTap:
                        isRecurred == false ? onSelectNextOccurrenceDate : null,
                    readOnly: true,
                    isRequired: true,
                  ),
                  12.vspace,
                  LabeledTextField(
                    isRequired: true,
                    labelName: repeatType == RepeatType.renewal
                        ? 'Next Renewal Due Date'
                        : 'Next Occurrence Due Date',
                    fieldHintText: repeatType == RepeatType.renewal
                        ? 'Select Next Renewal Due Date'
                        : 'Select Next Occurrence Due Date',
                    textFieldState: nextOccurrenceDueDateState,
                    onTap: isRecurred == false
                        ? onSelectNextOccurrenceDueDate
                        : null,
                    readOnly: true,
                  ),
                ],
                12.vspace,
              ],
            ],
          );
  }
}

class NoticeBadge extends StatelessWidget {
  final String message;
  final IconData? icon;
  final EdgeInsets? margin;
  final EdgeInsets? padding;

  const NoticeBadge({
    super.key,
    required this.message,
    this.icon,
    this.margin,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? 12.allPadding,
      padding: padding ?? 16.allPadding,
      decoration: BoxDecoration(
        borderRadius: 8.circularBorderRadius,
        color: Get.theme.colorScheme.secondaryContainer,
      ),
      child: Row(
        spacing: 8,
        children: [
          Icon(icon ?? UIcons.regularRounded.exclamation, size: 16),
          Text(message),
        ],
      ),
    );
  }
}
