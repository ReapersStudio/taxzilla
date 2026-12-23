import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

class CreateClientRequest {
  Name name;
  String? email;
  String accountType;
  String? businessName;
  ContactNumber contactNumber;
  String? agent;
  String? referredBy;
  String? cro;

  CreateClientRequest({
    required this.name,
    this.email,
    required this.accountType,
    required this.businessName,
    required this.contactNumber,
    this.agent,
    this.referredBy,
    this.cro,
  });

  Map<String, dynamic> toJson() => {
        'name': name.toJson(),
        'email': email,
        'businessName': businessName,
        'accountType': accountType,
        'contactNumber': contactNumber.toJson(),
        'agent': agent,
        'referredBy': referredBy,
        'cro': cro,
      };
}
