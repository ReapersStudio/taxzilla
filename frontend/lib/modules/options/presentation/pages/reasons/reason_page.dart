import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/reasons/reasons_list.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/tas_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class ReasonPage extends StatelessWidget {
  const ReasonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Column(
          children: [
            Padding(
              padding: 16.allPadding,
              child: TASAppBar(
                title: TrConstants.reason.tr,
              ),
            ),
            const Expanded(
              child: ReasonsList(),
            )
          ],
        ),
      ),
    );
  }
}
