import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';

class UpsertEmployeeRequest {
  Name? name;
  String? email;
  String? password;
  ContactNumber? contactNumber;
  String branch;
  String department;
  String designation;
  DateTime? joinedOn;
  String employeeId;
  String? gender;

  UpsertEmployeeRequest({
    this.name,
    this.email,
    this.password,
    this.contactNumber,
    this.gender,
    required this.branch,
    required this.department,
    required this.designation,
    this.joinedOn,
    required this.employeeId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name?.toJson(),
      'email': email,
      'password': password,
      'contactNumber': contactNumber?.toJson(),
      'branch': branch,
      'department': department,
      'designation': designation,
      'joinedOn': joinedOn?.toLocal().toIso8601String(),
      'employeeId': employeeId,
      'gender': gender,
    };
  }
}
