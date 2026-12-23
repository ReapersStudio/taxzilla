import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class SectionTitleWithEdit extends StatelessWidget {
  final String title;
  final bool showSaveButton;
  final Function()? onSave;
  final Function()? onEdit;

  const SectionTitleWithEdit({
    super.key,
    required this.title,
    required this.showSaveButton,
    required this.onSave,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return SectionTitle(
      title: title,
      trailing: Row(
        children: [
          if (showSaveButton)
            IconButton(
              onPressed: onSave,
              icon: Icon(
                UIcons.regularRounded.disk,
                size: 16,
              ),
            ),
          4.hspace,
          IconButton(
            onPressed: onEdit,
            icon: Icon(
              showSaveButton
                  ? UIcons.regularRounded.cross
                  : UIcons.regularRounded.pencil,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }
}
