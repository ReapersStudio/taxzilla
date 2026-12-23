class RemoveFcmTokenRequest {
  String? fcmToken;

  RemoveFcmTokenRequest({this.fcmToken});

  Map<String, dynamic> toJson() => {'fcmToken': fcmToken};
}
