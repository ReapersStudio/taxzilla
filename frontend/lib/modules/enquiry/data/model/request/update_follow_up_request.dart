class UpdateFollowUpRequest {
  final DateTime followup;
  final String reason;

  UpdateFollowUpRequest({
    required this.followup,
    required this.reason,
  });

  Map<String, dynamic> toJson() => {
        'followup': followup.toLocal().toIso8601String(),
        'reason': reason,
      };
}
