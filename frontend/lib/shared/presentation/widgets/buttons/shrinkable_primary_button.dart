import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class ShrinkablePrimaryButton extends StatelessWidget {
  final String label;
  final void Function()? onPressed;
  final IconData icon;
  final String? tooltip;

  const ShrinkablePrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.icon,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return context.isDesktop
        ? PrimaryButton.small(label: label, onPressed: onPressed, icon: icon)
        : IconButton(
            onPressed: onPressed,
            icon: Icon(icon),
            tooltip: tooltip,
          );
  }
}
