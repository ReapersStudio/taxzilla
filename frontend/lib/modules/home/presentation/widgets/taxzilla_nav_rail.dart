import 'package:flutter/material.dart';
import 'package:uicons/uicons.dart';

class TASNavRail extends StatefulWidget {
  final bool extended;
  final Widget navItems;
  final void Function() onPressedExtendIcon;

  const TASNavRail({
    super.key,
    required this.navItems,
    this.extended = true,
    required this.onPressedExtendIcon,
  });

  @override
  State<TASNavRail> createState() => _TASNavRailState();
}

class _TASNavRailState extends State<TASNavRail> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeIn,
      width: widget.extended ? 240 : 72,
      color: theme.colorScheme.surface,
      child: Column(
        children: [
          Divider(
            indent: widget.extended ? 24 : 16,
            endIndent: widget.extended ? 24 : 16,
          ),
          const SizedBox(
            height: 4,
          ),
          Expanded(
            child: SingleChildScrollView(
              child: widget.navItems,
            ),
          ),
          Align(
            alignment:
                widget.extended ? Alignment.centerRight : Alignment.center,
            child: IconButton(
              onPressed: widget.onPressedExtendIcon,
              icon: Icon(
                widget.extended
                    ? UIcons.regularRounded.angle_small_left
                    : UIcons.regularRounded.angle_small_right,
              ),
            ),
          )
        ],
      ),
    );
  }
}
