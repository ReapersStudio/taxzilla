import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

class UpdateUserRequest {
  Address? address;
  DateTime? dob;
  String? gender;
  Name? name;
  String? referredBy;

  UpdateUserRequest({
    this.address,
    this.dob,
    this.gender,
    this.name,
    this.referredBy,
  });

  Map<String, dynamic> toJson() => {
        if (address != null) 'address': address!.toJson(),
        if (dob != null) 'dob': dob?.toLocal().toIso8601String(),
        if (gender != null) 'gender': gender,
        if (name != null) 'name': name!.toJson(),
        if (referredBy != null) 'referredBy': referredBy,
      };
}
