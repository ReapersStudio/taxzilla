import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';

class MfaCard extends StatelessWidget {
  final String title;
  final String description;
  final void Function()? onSetUp;
  final String image;
  const MfaCard(
      {super.key,
      required this.title,
      required this.description,
      required this.onSetUp,
      required this.image});

  @override
  Widget build(BuildContext context) {
    return HoverableCard(
      child: Padding(
        padding: 16.allPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              image,
              width: 64,
              height: 64,
            ),
            16.vspace,
            Text(
              title,
              style: Get.theme.textTheme.titleMedium,
            ),
            8.vspace,
            Text(
              description,
              style: Get.theme.textTheme.labelMedium?.copyWith(
                color: Get.theme.hintColor,
              ),
            ),
            16.vspace,
            TextButton(
              onPressed: onSetUp,
              child: const Text('Set Up Now'),
            ),
          ],
        ),
      ),
    );
  }
}
