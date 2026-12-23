import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/address.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  @JsonKey(name: '_id')
  String id;
  Address? address;
  ContactNumber? contactNumber;
  String? email;
  String? gender;
  Name? name;
  bool? isActive;
  bool? isAgent;
  bool? isClient;
  bool? isEmployee;
  bool? isJobSeeker;
  bool? isVendor;
  String? registrationStatus;
  bool? isRegistered;
  bool? isEmailVerified;
  bool? isPhoneNumberVerified;
  BaseUser? createdBy;
  BaseUser? referredBy;
  String? profilePicture;
  DateTime? dob;
  DateTime? createdAt;
  DateTime? updatedAt;

  User({
    required this.id,
    this.address,
    this.contactNumber,
    this.email,
    this.gender,
    this.name,
    this.isActive,
    this.isAgent,
    this.isClient,
    this.isEmployee,
    this.isRegistered,
    this.createdBy,
    this.referredBy,
    this.profilePicture,
    this.createdAt,
    this.updatedAt,
    this.isJobSeeker,
    this.isVendor,
    this.registrationStatus,
    this.dob,
    this.isEmailVerified,
    this.isPhoneNumberVerified,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  UserType? get userType => isAgent == true
      ? UserType.agent
      : isClient == true
          ? UserType.client
          : isEmployee == true
              ? UserType.employee
              : isVendor == true
                  ? UserType.vendor
                  : isJobSeeker == true
                      ? UserType.jobSeeker
                      : null;
}
