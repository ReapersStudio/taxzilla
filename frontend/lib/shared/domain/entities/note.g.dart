// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Note _$NoteFromJson(Map<String, dynamic> json) => Note(
  by: json['by'] == null
      ? null
      : By.fromJson(json['by'] as Map<String, dynamic>),
  note: json['note'] as String?,
  on: json['on'] == null ? null : DateTime.parse(json['on'] as String),
  isAuto: json['isAuto'] as bool?,
);
