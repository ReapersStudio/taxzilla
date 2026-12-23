class RejectDocumentRequest {
  final String reason;

  RejectDocumentRequest({
    required this.reason,
  });

  Map<String, dynamic> toJson() => {'reason': reason};
}
