import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/document/data/model/request/create_file.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:uicons/uicons.dart';

class PreviewCard extends StatelessWidget {
  final CreateFile file;
  final void Function() onRemove;
  const PreviewCard({
    super.key,
    required this.file,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: 4.allCircularBorderRadius,
                  ),
                  child: Image.asset(
                    file.fileType.thumbnail,
                    height: 24,
                    width: 24,
                  ),
                ),
                8.hspace,
                Expanded(
                    child: Text(
                  file.fileName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                )),
                IconButton(
                  onPressed: onRemove,
                  icon: Icon(UIcons.regularRounded.cross),
                  iconSize: 16,
                ),
              ],
            ),
            16.vspace,
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: file.fileType.fileType == FileType.image
                        ? MemoryImage(
                            file.file,
                          ) as ImageProvider
                        : AssetImage(file.fileType.thumbnail),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: 16.circularBorderRadius.topLeft,
                    topRight: Radius.zero,
                    bottomLeft: Radius.zero,
                    bottomRight: 64.circularBorderRadius.bottomRight,
                  ),
                ),
              ),
            ),
            4.vspace,
          ],
        ),
      ),
    );
  }
}
