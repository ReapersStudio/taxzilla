import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:collection/collection.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

class CognitoUser {
  final String? email;
  final String? name;
  final bool? emailVerified;
  final String? phoneNumber;
  final bool? phoneNumberVerified;
  final String? gender;
  final String? userId;
  final String? sub;
  final String? picture;
  final bool? isAgent;
  final bool? isApproved;
  final bool? isClient;
  final bool? isEmployee;

  CognitoUser({
    this.email,
    this.name,
    this.emailVerified,
    this.gender,
    this.phoneNumber,
    this.phoneNumberVerified,
    this.userId,
    this.picture,
    this.sub,
    this.isAgent,
    this.isApproved,
    this.isClient,
    this.isEmployee,
  });

  factory CognitoUser.fromUserAttributes(List<AuthUserAttribute> attributes) {
    return CognitoUser(
      email: attributes
          .firstWhereOrNull((e) => e.userAttributeKey.key == 'email')
          ?.value,
      name: attributes
          .firstWhereOrNull((e) => e.userAttributeKey.key == 'name')
          ?.value,
      emailVerified: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'email_verified')
              ?.value
              .toLowerCase() ==
          'true',
      phoneNumber: attributes
          .firstWhereOrNull((e) => e.userAttributeKey.key == 'phone_number')
          ?.value,
      phoneNumberVerified: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'phone_number_verified')
              ?.value
              .toLowerCase() ==
          'true',
      isAgent: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'custom:is_agent')
              ?.value
              .toLowerCase() ==
          'true',
      isApproved: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'custom:is_approved')
              ?.value
              .toLowerCase() ==
          'true',
      isClient: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'custom:is_client')
              ?.value
              .toLowerCase() ==
          'true',
      isEmployee: attributes
              .firstWhereOrNull(
                  (e) => e.userAttributeKey.key == 'custom:is_employee')
              ?.value
              .toLowerCase() ==
          'true',
      gender: attributes
              .firstWhereOrNull((e) => e.userAttributeKey.key == 'gender')
              ?.value ??
          '',
      userId: attributes
          .firstWhereOrNull((e) => e.userAttributeKey.key == 'userId')
          ?.value,
      picture: attributes
              .firstWhereOrNull((e) => e.userAttributeKey.key == 'picture')
              ?.value ??
          '',
      sub: attributes
              .firstWhereOrNull((e) => e.userAttributeKey.key == 'sub')
              ?.value ??
          '',
    );
  }

  FilterUserData toFilterUserData() => FilterUserData(
      id: userId ?? '', name: name ?? '', profilePicture: picture);
}
