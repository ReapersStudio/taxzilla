class ConvertToClientRequest {
  String accountType;
  String? businessName;
  String userId;

  ConvertToClientRequest({
    required this.accountType,
    required this.businessName,
    required this.userId,
  });

  Map<String, dynamic> toJson() => {
        'accountType': accountType,
        'businessName': businessName,
        'userId': userId
      };
}
