import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class ShrinkableIconButton extends StatelessWidget {
  final String label;
  final Function()? onPressed;
  final IconData icon;
  final String? tooltip;
  final bool isLoading;
  const ShrinkableIconButton({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
    this.tooltip,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return context.isDesktop
        ? SecondaryButton.small(
            label: label,
            onPressed: onPressed,
            icon: icon,
            isLoading: isLoading,
          )
        : IconButton(
            onPressed: onPressed,
            icon: isLoading
                ? const SizedBox(
                    height: 16, width: 16, child: CircularProgressIndicator())
                : Icon(icon),
            tooltip: tooltip,
          );
  }
}
