class ApplyDesignationRequest {
  final String designationId;

  ApplyDesignationRequest({required this.designationId});

  Map<String, dynamic> toJson() => {'designationId': designationId};
}
