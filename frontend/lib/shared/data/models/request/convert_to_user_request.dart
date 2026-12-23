class ConvertToUserRequest {
  final String userId;

  ConvertToUserRequest({required this.userId});

  Map<String, dynamic> toJson() => {'userId': userId};
}
