import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/prefixes/prefixes_card.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/task_status/task_status_layout.dart';

class OthersTab extends StatelessWidget {
  const OthersTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: context.height,
          minWidth: context.width,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            16.vspace,
            const PrefixesCard(),
            16.vspace,
            const TaskStatusLayout(),
            16.vspace,
          ],
        ),
      ),
    );
  }
}
