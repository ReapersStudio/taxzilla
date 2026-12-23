class DeleteRequiredDocRequest {
  String docType;

  DeleteRequiredDocRequest({
    required this.docType,
  });

  Map<String, dynamic> toJson() => {'docType': docType};
}
