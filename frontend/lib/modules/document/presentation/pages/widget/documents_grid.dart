import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

class DocumentsGrid extends StatelessWidget {
  final List<Document> documents;
  final Function(Document document) onTapDocument;
  final Function(Document document)? onLongPressDocument;
  final bool isFolder;
  final String title;

  const DocumentsGrid({
    super.key,
    required this.title,
    required this.documents,
    required this.onTapDocument,
    this.onLongPressDocument,
    this.isFolder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          child: Text(
            title,
            style: Get.theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        16.vspace,
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            crossAxisSpacing: 8,
            mainAxisExtent: 200,
          ),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: documents.length,
          itemBuilder: (context, index) {
            final CustomFileType? fileType =
                documents[index].fileType.toCustomFileType();

            return InkWell(
              onTap: () => onTapDocument(documents[index]),
              onLongPress: onLongPressDocument == null
                  ? null
                  : () => onLongPressDocument!(documents[index]),
              overlayColor: const WidgetStatePropertyAll(Colors.transparent),
              child: Padding(
                padding: 16.allPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      child: Image.asset(
                        isFolder
                            ? AppAssets.folder
                            : fileType?.thumbnail ?? AppAssets.file,
                      ),
                    ),
                    Text(
                      documents[index].name ?? '',
                      style: Get.theme.textTheme.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                    ),
                    4.vspace,
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
