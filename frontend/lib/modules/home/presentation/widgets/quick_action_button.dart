import 'package:flutter/material.dart';

class QuickActionButton extends StatelessWidget {
  final Widget? icon;
  final void Function()? onPressed;
  final String text;
  
  const QuickActionButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 200,
      child: TextButton.icon(
        onPressed: onPressed,
        icon: icon,
        label: Row(
          children: [
            Text(text),
          ],
        ),
      ),
    );
  }
}
