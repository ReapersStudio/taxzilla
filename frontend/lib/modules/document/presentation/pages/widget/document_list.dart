import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/documents_grid.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/documents_header.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';

class DocumentList extends StatelessWidget {
  final List<Document> files;
  final List<Document> folders;
  final void Function(Document document) onTapDocument;
  final String? title;
  final Function()? onCreateFile;
  final Function()? onCreateFolder;
  final Function()? onBackButtonClick;
  final Function(Document document)? onLongPressDocument;
  final bool isPermissionDenied;
  final bool showBackButton;

  const DocumentList({
    super.key,
    required this.files,
    required this.folders,
    required this.isPermissionDenied,
    required this.onTapDocument,
    required this.title,
    this.onBackButtonClick,
    this.onCreateFile,
    this.onCreateFolder,
    this.onLongPressDocument,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (showBackButton)
              BackButton(
                onPressed: onBackButtonClick,
              ),
            Expanded(
              child: DocumentsHeader(
                title: title,
                onCreateFile: onCreateFile,
                onCreateFolder: onCreateFolder,
              ),
            ),
          ],
        ),
        16.vspace,
        Expanded(
          child: SingleChildScrollView(
            child: files.isEmpty && folders.isEmpty
                ? Center(
                    child: isPermissionDenied
                        ? const NoPermissionMessage()
                        : const NoContentMessage(
                            title: 'No Documents Found',
                            image: AppAssets.documentNotFoundIllustration,
                            showBackButton: false,
                          ),
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (folders.isNotEmpty) ...[
                        DocumentsGrid(
                          title: 'Folders',
                          documents: folders,
                          onTapDocument: onTapDocument,
                          onLongPressDocument: onLongPressDocument,
                          isFolder: true,
                        ),
                        const Divider(
                          indent: 24,
                          endIndent: 24,
                        ),
                      ],
                      if (files.isNotEmpty)
                        DocumentsGrid(
                          title: 'Files',
                          documents: files,
                          onTapDocument: onTapDocument,
                          onLongPressDocument: onLongPressDocument,
                        ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
