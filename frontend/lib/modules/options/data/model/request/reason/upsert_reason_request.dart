class UpsertReasonRequest {
  String reason;
  String? type;

  UpsertReasonRequest({
    required this.reason,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'reason': reason,
      if (type != null) 'type': type,
    };
  }
}
