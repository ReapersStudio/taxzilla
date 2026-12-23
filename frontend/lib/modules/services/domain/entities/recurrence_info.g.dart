// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurrence_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecurrenceInfo _$RecurrenceInfoFromJson(Map<String, dynamic> json) =>
    RecurrenceInfo(
      nextRecurrence: json['nextRecurrence'] == null
          ? null
          : DateTime.parse(json['nextRecurrence'] as String),
      nextRecurrenceDueDate: json['nextRecurrenceDueDate'] == null
          ? null
          : DateTime.parse(json['nextRecurrenceDueDate'] as String),
    );
