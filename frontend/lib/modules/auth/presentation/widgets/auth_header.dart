import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/widgets/taxzilla_logo.dart';

class AuthHeader extends StatelessWidget {
  final String? title;
  final String? subTitle;
  final String illustrationAsset;
  final EdgeInsetsGeometry? padding;

  const AuthHeader({
    super.key,
    this.title,
    this.subTitle,
    this.illustrationAsset = AppAssets.loginHeader,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool compact = constraints.maxWidth < 720;
        final double headerPadding = compact ? 20 : context.l.toDouble();
        final double imageSize = compact
            ? (constraints.maxWidth * 0.30).clamp(120.0, 156.0).toDouble()
            : 156;

        final Widget copy = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TaxzillaTextLogo(alignment: Alignment.centerLeft),
            24.vspace,
            Text(
              title ?? 'Hello,',
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w900,
                color: title == null ? Get.theme.colorScheme.primary : null,
              ),
            ),
            8.vspace,
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Text(
                subTitle ?? 'Navigate your success with TAXZILLA.',
                style: context.textTheme.labelMedium?.copyWith(height: 1.5),
              ),
            ),
          ],
        );

        final Widget illustration = Container(
          alignment: compact ? Alignment.centerRight : Alignment.topRight,
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [
                AppColors.primaryColor.withValues(alpha: 0.26),
                AppColors.primaryColor.withValues(alpha: 0.0),
              ],
              center: const Alignment(1.05, -0.9),
              radius: 1.0,
              stops: const <double>[0.2, 1.0],
            ),
          ),
          padding: EdgeInsets.all(compact ? 8 : 10),
          child: Image.asset(
            illustrationAsset,
            fit: BoxFit.contain,
            width: imageSize,
            height: imageSize,
          ),
        );

        return Padding(
          padding:
              padding ??
              EdgeInsets.fromLTRB(
                headerPadding,
                headerPadding,
                compact ? headerPadding : 0,
                0,
              ),
          child: compact
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    copy,
                    16.vspace,
                    Align(
                      alignment: Alignment.centerRight,
                      child: illustration,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: copy),
                    24.hspace,
                    illustration,
                  ],
                ),
        );
      },
    );
  }
}
