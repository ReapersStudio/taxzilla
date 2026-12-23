class UpsertRequiredDocRequest {
  String docType;
  String? note;
  bool? isMandatory;

  UpsertRequiredDocRequest({
    required this.docType,
    this.note,
    this.isMandatory,
  });

  Map<String, dynamic> toJson() => {
        'docType': docType,
        if (note != null) 'note': note,
        if (isMandatory != null) 'isMandatory': isMandatory,
      };
}
