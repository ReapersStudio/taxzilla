import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class NameWithPicture extends StatelessWidget {
  final String? profilePicture;
  final Name? name;
  const NameWithPicture({
    super.key,
    required this.name,
    required this.profilePicture,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        ProfilePicture.small(
          image: profilePicture,
          userType: UserType.employee,
        ),
        8.hspace,
        Expanded(
          child: Text(
            name?.fullName ?? '',
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
