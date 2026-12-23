import 'package:flutter/material.dart';

class DateRangePickerCard extends StatelessWidget {
  final Widget child;
  const DateRangePickerCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.sizeOf(context);
    return AlertDialog(
      backgroundColor: Colors.transparent,
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: 600,
          minWidth: 360,
          maxWidth: size.width / 2,
        ),
        child: child,
      ),
    );
  }
}
