class DeactivateEmployeeRequest {
  final String id;
  final String migrateTo;

  DeactivateEmployeeRequest({required this.id, required this.migrateTo});

  Map<String, dynamic> toJson() => {'migrateTo': migrateTo};
}
