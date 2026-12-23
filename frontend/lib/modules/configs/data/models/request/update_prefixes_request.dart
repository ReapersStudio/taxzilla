class UpdatePrefixesRequest {
  String? enquiriesPrefix;
  String? jobsPrefix;
  String? tasksPrefix;

  UpdatePrefixesRequest({
    this.enquiriesPrefix,
    this.jobsPrefix,
    this.tasksPrefix,
  });

  factory UpdatePrefixesRequest.fromJson(Map<String, dynamic> json) {
    return UpdatePrefixesRequest(
      enquiriesPrefix: json['enquiriesPrefix'] as String?,
      jobsPrefix: json['jobsPrefix'] as String?,
      tasksPrefix: json['tasksPrefix'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'enquiriesPrefix': enquiriesPrefix,
        'jobsPrefix': jobsPrefix,
        'tasksPrefix': tasksPrefix,
      };
}
