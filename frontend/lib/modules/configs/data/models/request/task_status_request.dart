class CreateTaskStatusRequest {
  String name;
  String color;

  CreateTaskStatusRequest({
    required this.color,
    required this.name,
  });

  Map<String, dynamic> toJson() => {'name': name, 'color': color};
}

class UpdateTaskStatusRequest {
  String id;
  String color;

  UpdateTaskStatusRequest({
    required this.color,
    required this.id,
  });

  Map<String, dynamic> toJson() => {'color': color};
}
