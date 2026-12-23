import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HoverableCard extends StatefulWidget {
  final Widget child;
  final Color? color;
  final Clip? clipBehavior;

  const HoverableCard({
    super.key,
    required this.child,
    this.color,
    this.clipBehavior,
  });

  @override
  State<HoverableCard> createState() => _HoverableCardState();
}

class _HoverableCardState extends State<HoverableCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        isHovered = true;
        setState(() {});
      },
      onExit: (_) {
        isHovered = false;
        setState(() {});
      },
      child: Card(
        color: widget.color,
        clipBehavior: widget.clipBehavior,
        elevation: isHovered ? 24 : Get.theme.cardTheme.elevation,
        child: widget.child,
      ),
    );
  }
}
