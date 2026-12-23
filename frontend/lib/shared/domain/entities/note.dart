import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/by.dart';

part 'note.g.dart';

@JsonSerializable()
class Note {
  String? note;
  By? by;
  DateTime? on;
  bool? isAuto;

  Note({
    this.by,
    this.note,
    this.on,
    this.isAuto
  });

  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);
}
