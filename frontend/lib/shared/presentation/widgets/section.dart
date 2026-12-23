import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool? isEditMode;
  final bool isSaveEnabled;
  final bool isLoading;
  final Function()? onPressedEdit;
  final Function()? onPressedSave;
  final Widget? trailing;
  final CrossAxisAlignment crossAxisAlignment;

  const Section({
    super.key,
    required this.title,
    required this.children,
    this.isEditMode,
    this.isSaveEnabled = false,
    this.isLoading = false,
    this.onPressedEdit,
    this.onPressedSave,
    this.trailing,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: crossAxisAlignment,
      children: [
        if (isEditMode == null) 8.vspace,
        SectionTitle(
          title: title,
          trailing: trailing ??
              (isEditMode != null
                  ? Row(
                      children: [
                        if (isSaveEnabled && isEditMode == true) ...[
                          IconButton(
                            onPressed: onPressedSave,
                            icon: isLoading
                                ? const SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: CircularProgressIndicator(),
                                  )
                                : Icon(
                                    UIcons.regularRounded.disk,
                                    size: 16,
                                  ),
                          ),
                        ],
                        IconButton(
                          onPressed: onPressedEdit,
                          icon: Icon(
                            isEditMode == true
                                ? UIcons.regularRounded.cross
                                : UIcons.regularRounded.pencil,
                            size: 16,
                          ),
                        ),
                      ],
                    )
                  : const SizedBox()),
        ),
        if (isEditMode == null) 8.vspace,
        if (children.isNotEmpty)
          HoverableCard(
            child: Padding(
              padding: 12.allPadding,
              child: Column(
                crossAxisAlignment: crossAxisAlignment,
                children: children,
              ),
            ),
          ),
      ],
    );
  }
}
