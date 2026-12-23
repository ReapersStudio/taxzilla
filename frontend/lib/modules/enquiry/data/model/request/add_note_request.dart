class AddNoteRequest {
  final String note;

  AddNoteRequest({required this.note});

  Map<String, dynamic> toJson() => {'note': note};
}
