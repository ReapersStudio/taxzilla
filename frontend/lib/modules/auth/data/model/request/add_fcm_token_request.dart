class AddFcmTokenRequest {
  String? fcmToken;
  String? deviceId;
  String? platform;

  AddFcmTokenRequest({this.fcmToken, this.deviceId, this.platform});

  Map<String, dynamic> toJson() => {
        'fcmToken': fcmToken,
        'deviceId': deviceId,
        'platform': platform,
      };
}
