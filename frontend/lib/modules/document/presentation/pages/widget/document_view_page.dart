import 'package:flutter/material.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';

class DocumentViewPage extends StatelessWidget {
  const DocumentViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: DocumentCard(isFromDrawer: false),
    );
  }
}
