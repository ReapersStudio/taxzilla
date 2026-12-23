import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:uicons/uicons.dart';

class ErrorCard extends StatelessWidget {
  final String error;
  final Function()? onClearError;

  const ErrorCard({
    super.key,
    required this.error,
    required this.onClearError,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 8.verticalPadding,
      child: Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.error,
          borderRadius: 8.allCircularBorderRadius,
        ),
        child: Padding(
          padding: 8.allPadding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppAssets.overdue,
                fit: BoxFit.contain,
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                    Get.theme.colorScheme.onError, BlendMode.srcIn),
              ),
              16.hspace,
              Expanded(
                child: Text(
                  error,
                  style: Get.textTheme.titleMedium
                      ?.copyWith(color: Get.theme.colorScheme.onError),
                ),
              ),
              16.hspace,
              IconButton(
                onPressed: onClearError,
                icon: Icon(UIcons.regularRounded.cross),
                color: Colors.black,
                iconSize: 16,
              )
            ],
          ),
        ),
      ),
    );
  }
}
