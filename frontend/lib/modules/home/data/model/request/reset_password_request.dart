class ResetPasswordRequest {
  String password;

  ResetPasswordRequest({
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'password': password,
      };
}
