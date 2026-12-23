import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/shrinkable_icon_button.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class DocumentsHeader extends StatelessWidget {
  final String? title;
  final Function()? onCreateFile;
  final Function()? onCreateFolder;

  const DocumentsHeader({
    super.key,
    required this.title,
    required this.onCreateFile,
    required this.onCreateFolder,
  });

  @override
  Widget build(BuildContext context) {
    return SectionTitle(
      title: title ?? TrConstants.documents.tr,
      titleFlex: context.isMobile ? 1 : 4,
      trailing: Expanded(
        flex: context.isMobile ? 1 : 6,
        child: Padding(
          padding: 16.allPadding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ShrinkableIconButton(
                label: TrConstants.folder.tr,
                onPressed: onCreateFolder,
                icon: UIcons.regularRounded.plus,
              ),
              16.hspace,
              ShrinkableIconButton(
                label: TrConstants.upload.tr,
                onPressed: onCreateFile,
                icon: UIcons.regularRounded.upload,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
