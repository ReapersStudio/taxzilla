// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_user_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateUserRequest _$CreateUserRequestFromJson(Map<String, dynamic> json) =>
    CreateUserRequest(
      contactNumber: ContactNumber.fromJson(
        json['contactNumber'] as Map<String, dynamic>,
      ),
      name: Name.fromJson(json['name'] as Map<String, dynamic>),
      email: json['email'] as String?,
      referredBy: json['referredBy'] as String?,
    );

Map<String, dynamic> _$CreateUserRequestToJson(CreateUserRequest instance) =>
    <String, dynamic>{
      'name': instance.name.toJson(),
      'contactNumber': instance.contactNumber.toJson(),
      'email': instance.email,
      'referredBy': instance.referredBy,
    };
