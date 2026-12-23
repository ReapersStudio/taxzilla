import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class NoContentMessage extends StatelessWidget {
  final String title;
  final String? message;
  final String image;
  final bool isSVG;
  final String? actionButtonName;
  final void Function()? onPressed;
  final bool showBackButton;
  final Color? svgColor;

  const NoContentMessage({
    super.key,
    required this.title,
    this.message,
    this.actionButtonName,
    this.onPressed,
    this.image = AppAssets.empty,
    this.isSVG = false,
    this.showBackButton = true,
    this.svgColor,
  });

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showBackButton)
          const Row(
            children: [BackButton()],
          ),
        Container(
          padding: const EdgeInsets.all(16),
          constraints: const BoxConstraints(
            minWidth: 200,
            minHeight: 200,
            maxHeight: 360,
            maxWidth: 360,
          ),
          child: isSVG
              ? SvgPicture.asset(
                  image,
                  fit: BoxFit.contain,
                  colorFilter: svgColor != null
                      ? ColorFilter.mode(svgColor!, BlendMode.srcIn)
                      : null,
                )
              : Image.asset(
                  image,
                  fit: BoxFit.contain,
                ),
        ),
        Text(
          title,
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        16.vspace,
        if (message != null) ...[
          Text(
            message!,
            style: theme.textTheme.labelMedium,
            textAlign: TextAlign.center,
          ),
          16.vspace,
        ],
        if (actionButtonName != null) ...[
          PrimaryButton.small(
            label: actionButtonName!,
            onPressed: onPressed,
          ),
          16.vspace,
        ]
      ],
    );
  }
}
