class MarkAsRead {
  String? message;
  bool? isSuccess;

  MarkAsRead({this.message, this.isSuccess});

  factory MarkAsRead.fromJson(Map<String, dynamic> json) => MarkAsRead(
        message: json['message'] as String?,
        isSuccess: json['data'] as bool?,
      );
}
