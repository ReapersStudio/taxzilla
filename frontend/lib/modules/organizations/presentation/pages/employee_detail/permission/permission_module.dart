import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class PermissionModule extends StatelessWidget {
  final String moduleName;
  final List<Widget> permissions;

  const PermissionModule({
    super.key,
    required this.moduleName,
    required this.permissions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 16.allPadding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SectionTitle(title: moduleName),
          16.vspace,
          Padding(
            padding: 16.horizontalPadding,
            child: ListView(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              children: permissions,
            ),
          ),
        ],
      ),
    );
  }
}
