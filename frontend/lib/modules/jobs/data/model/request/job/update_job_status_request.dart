class UpdateJobStatusRequest {
  String status;
  String? reason;

  UpdateJobStatusRequest({
    required this.status,
    this.reason,
  });

  Map<String, dynamic> toJson() => {
        if (reason != null) 'reason': reason,
        'status': status,
      };
}
