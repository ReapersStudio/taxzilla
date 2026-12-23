import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

class AuthTitle extends StatelessWidget {
  final String title;
  final int count;
  final int selectedIndex;
  final bool showBackButton;
  final void Function()? onBack;

  const AuthTitle({
    super.key,
    required this.title,
    required this.count,
    required this.selectedIndex,
    this.showBackButton = false,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (showBackButton) ...[
          BackButton(onPressed: onBack),
          8.hspace,
        ],
        Text(
          title,
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ),
        const Spacer(),
        ...List.generate(
          count,
          (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 5,
              ),
              child: AnimatedContainer(
                curve: Curves.easeIn,
                duration: const Duration(
                  microseconds: 500,
                ),
                height: 12,
                width: index == selectedIndex ? 34 : 12,
                decoration: BoxDecoration(
                  color: index == selectedIndex
                      ? AppColors.primaryColor
                      : AppColors.primaryColor.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(
                    20,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
