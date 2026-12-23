import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';

class UpdateUserContactInfo {
  String? email;
  ContactNumber? contactNumber;

  UpdateUserContactInfo({
    this.email,
    this.contactNumber,
  });

  Map<String, dynamic> toJson() => {
        'email': email,
        'contactNumber': contactNumber?.toJson(),
      };
}
