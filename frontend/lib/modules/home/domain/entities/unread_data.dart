class UnReadData {
  int? unreadNotifications;

  UnReadData({this.unreadNotifications});

  factory UnReadData.fromJson(Map<String, dynamic> json) => UnReadData(
        unreadNotifications: json['unreadNotifications'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'unreadNotifications': unreadNotifications,
      };
}
