import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_layout.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Padding(
          padding: context.m.allPadding,
          child: const NotificationLayout(),
        ),
      ),
    );
  }
}
