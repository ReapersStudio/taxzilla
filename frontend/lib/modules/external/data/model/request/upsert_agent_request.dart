import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

class UpsertAgentRequest {
  Name name;
  String? email;
  ContactNumber contactNumber;

  UpsertAgentRequest({
    required this.name,
    this.email,
    required this.contactNumber,
  });

  Map<String, dynamic> toJson() => {
        'name': name.toJson(),
        'email': email,
        'contactNumber': contactNumber.toJson(),
      };
}
