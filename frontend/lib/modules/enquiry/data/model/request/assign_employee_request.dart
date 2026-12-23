class AssignEmployeeRequest {
  final String assignTo;

  AssignEmployeeRequest({required this.assignTo});

  Map<String, dynamic> toJson() => {'assignTo': assignTo};
}
