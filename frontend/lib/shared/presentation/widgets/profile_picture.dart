import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:uicons/uicons.dart';

class ProfilePicture extends StatelessWidget {
  final String? image;
  final String? icon;
  final int radius;
  final void Function()? onTap;
  final bool? isHovered;
  final UserType userType;
  final void Function(bool)? onHoveredProfile;

  const ProfilePicture({
    super.key,
    required this.image,
    this.icon,
    this.radius = 36,
    this.onTap,
    this.isHovered = false,
    this.onHoveredProfile,
    this.userType = UserType.employee,
  });

  const ProfilePicture.edit({
    super.key,
    required this.image,
    this.icon,
    this.radius = 36,
    this.onTap,
    this.isHovered = false,
    this.onHoveredProfile,
    this.userType = UserType.employee,
  });

  const ProfilePicture.small({
    super.key,
    required this.image,
    this.icon,
    this.radius = 16,
    this.onTap,
    this.isHovered = false,
    this.onHoveredProfile,
    this.userType = UserType.employee,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      clipBehavior: Clip.hardEdge,
      duration: 400.milliseconds,
      height: radius * 2,
      width: radius * 2,
      decoration: BoxDecoration(
        borderRadius: radius.circularBorderRadius,
        color: Get.theme.colorScheme.primary,
        image: DecorationImage(
          fit: BoxFit.cover,
          image: image.isNotNullOrBlank
              ? NetworkImage(image!)
              : AssetImage(icon ?? userType.image) as ImageProvider,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          hoverColor: Get.theme.highlightColor.withOpacity(0.5),
          onHover: onHoveredProfile == null
              ? null
              : (value) => onHoveredProfile!(value),
          onTap: onTap,
          child: Visibility(
            visible: isHovered ?? false,
            child: Center(
              child: Icon(
                UIcons.regularRounded.camera,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
