import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class SecondaryButton extends StatefulWidget {
  final int borderRadius;

  final bool isLoading;

  final String label;

  final double? height;

  final double? width;

  final IconData? icon;
  final String? tooltip;

  final void Function()? onPressed;

  const SecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.borderRadius,
    this.height = AppSizes.button,
    this.icon,
    this.tooltip,
    this.width,
  });

  const SecondaryButton.small({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.buttonBorderRadius,
    this.height = AppSizes.smallButton,
    this.icon,
    this.tooltip,
    this.width,
  });

  @override
  State<SecondaryButton> createState() => _SecondaryButtonState();
}

class _SecondaryButtonState extends State<SecondaryButton>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    scaleAnimation = Tween<double>(begin: 1, end: 0.8).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    super.dispose();

    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        animationController.forward();
      },
      onTapUp: (_) {
        animationController.reverse();
      },
      onTapCancel: () {
        animationController.reverse();
      },
      onTap: () async {
        animationController.forward();
        await Future.delayed(const Duration(milliseconds: 200));
      },
      child: AnimatedBuilder(
        animation: animationController,
        builder: (context, child) {
          return Transform.scale(
              scale: scaleAnimation.value,
              child: SizedBox(
                height: widget.height,
                width: widget.width,
                child: OutlinedButton(
                  onPressed: widget.onPressed,
                  style: Get.theme.outlinedButtonTheme.style?.copyWith(
                    foregroundColor: WidgetStateProperty.resolveWith(
                        (Set<WidgetState> states) {
                      if (states.contains(WidgetState.hovered)) {
                        return Get.theme.colorScheme.onPrimary;
                      }
                      return Get.theme.colorScheme.primary;
                    }),
                    iconColor: WidgetStateProperty.resolveWith(
                        (Set<WidgetState> states) {
                      if (states.contains(WidgetState.hovered)) {
                        return Get.theme.colorScheme.onPrimary;
                      }
                      return Get.theme.colorScheme.primary;
                    }),
                    overlayColor: WidgetStatePropertyAll(
                      Get.theme.colorScheme.primary,
                    ),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: widget.borderRadius.circularBorderRadius,
                      ),
                    ),
                  ),
                  child: widget.isLoading
                      ? SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            color: Get.isDarkMode ? Colors.black : Colors.white,
                          ),
                        )
                      : Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (widget.icon != null) ...[
                              Icon(
                                widget.icon,
                                size: 16,
                              ),
                              8.hspace,
                            ],
                            Text(
                              widget.label,
                            ),
                          ],
                        ),
                ),
              ));
        },
      ),
    );
  }
}
