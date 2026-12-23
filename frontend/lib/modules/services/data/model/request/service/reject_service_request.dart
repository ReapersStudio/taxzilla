class RejectServiceRequest {
  final String replaceWith;

  RejectServiceRequest({required this.replaceWith});

  Map<String, dynamic> toJson() => {'replaceWith': replaceWith};
}
