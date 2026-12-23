class UnreadCount {
  String? message;
  int? data;

  UnreadCount({this.message, this.data});

  factory UnreadCount.fromJson(Map<String, dynamic> json) => UnreadCount(
        message: json['message'] as String?,
        data: json['data'] as int?,
      );
}
