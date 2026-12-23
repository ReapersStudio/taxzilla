import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdfx/pdfx.dart';

class PdfViewCard extends StatelessWidget {
  final double? height;
  final String page;
  final PdfController controller;
  final void Function(int)? onPageChanged;
  final void Function(PdfDocument)? onDocumentLoaded;
  const PdfViewCard({
    super.key,
    this.height,
    required this.page,
    required this.controller,
    required this.onPageChanged,
    required this.onDocumentLoaded,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: height,
          width: Get.size.width,
          child: PdfView(
            scrollDirection: Axis.vertical,
            renderer: (page) => page.render(
              width: page.width,
              height: page.height,
            ),
            controller: controller,
            onPageChanged: onPageChanged,
            onDocumentError: (error) {
              log('Web Pdf error ${error.toString()}');
            },
            onDocumentLoaded: onDocumentLoaded,
          ),
        ),
        Align(
          alignment: Alignment.bottomRight,
          child: Text(
            page,
          ),
        )
      ],
    );
  }
}
