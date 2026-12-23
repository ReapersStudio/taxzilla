class RegisterRequest {
  final Name name;
  final String email;
  final String dob;
  final ContactNumber contactNumber;
  final String userType;
  final String password;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.dob,
    required this.contactNumber,
    required this.userType,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'name': name.toJson(),
        'email': email,
        'dob': dob,
        'contactNumber': contactNumber.toJson(),
        'userType': userType,
        'password': password,
      };
}

class Name {
  final String first;
  final String last;

  Name({required this.first, required this.last});

  Map<String, dynamic> toJson() => {
        'first': first,
        'last': last,
      };
}

class ContactNumber {
  final String countryCode;
  final String number;
  final bool isPrimary;
  final bool isWhatsApp;

  ContactNumber({
    required this.countryCode,
    required this.number,
    this.isPrimary = true,
    this.isWhatsApp = false,
  });

  Map<String, dynamic> toJson() => {
        'countryCode': int.parse(countryCode),
        'number': int.parse(number),
        'isPrimary': isPrimary,
        'isWhatsApp': isWhatsApp,
      };
}
