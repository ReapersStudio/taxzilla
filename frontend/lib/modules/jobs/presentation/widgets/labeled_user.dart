import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class LabeledUser extends StatelessWidget {
  final String label;
  final String? name;
  final String? profile;
  final UserType userType;

  const LabeledUser({
    super.key,
    required this.label,
    required this.name,
    required this.profile,
    this.userType = UserType.employee,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Get.textTheme.labelLarge?.copyWith(
            color: Get.theme.hintColor,
          ),
        ),
        4.vspace,
        Row(
          children: [
            ProfilePicture.small(
              image: profile,
              userType: userType,
            ),
            8.hspace,
            Text(
              name ?? '',
              style: Get.textTheme.bodyMedium,
            ),
          ],
        ),
      ],
    );
  }
}
