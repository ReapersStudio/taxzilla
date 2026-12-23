import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';

class UpsertBranchRequest {
  String name;
  String description;
  Address address;
  List<ContactNumber> contactNumbers;
  String email;

  UpsertBranchRequest({
    required this.name,
    required this.description,
    required this.address,
    required this.contactNumbers,
    required this.email,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'address': address,
      'contactNumbers': contactNumbers,
      'email': email,
    };
  }
}
