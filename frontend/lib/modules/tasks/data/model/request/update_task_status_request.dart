class UpdateTaskStatusRequest {
  String jobStatus;
  String? reason;

  UpdateTaskStatusRequest({
    required this.jobStatus,
    this.reason,
  });

  Map<String, dynamic> toJson() => {
        if (reason != null) 'reason': reason,
        'jobStatus': jobStatus,
      };
}
