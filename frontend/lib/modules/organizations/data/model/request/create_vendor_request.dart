import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

class CreateVendorRequest {
  Name name;
  String? email;
  ContactNumber contactNumber;
  List<String> vendorType;

  CreateVendorRequest({
    required this.name,
    required this.contactNumber,
    required this.vendorType,
    this.email,
  });

  Map<String, dynamic> toJson() => {
        'name': name.toJson(),
        'email': email,
        'contactNumber': contactNumber.toJson(),
        'vendorTypes': vendorType
      };
}
