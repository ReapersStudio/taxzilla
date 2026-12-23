import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class ShrinkableSecondaryButton extends StatelessWidget {
  final String label;
  final void Function()? onPressed;
  final IconData icon;
  final String? tooltip;

  const ShrinkableSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return context.isDesktop
        ? SecondaryButton.small(label: label, onPressed: onPressed, icon: icon)
        : IconButton(
            onPressed: onPressed,
            icon: Icon(icon),
            tooltip: tooltip,
          );
  }
}
