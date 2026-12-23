import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:uicons/uicons.dart';

class FilterActionButtons extends StatelessWidget {
  final Function() onFilter;
  final Function() onClearFilter;
  const FilterActionButtons({
    super.key,
    required this.onFilter,
    required this.onClearFilter,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Expanded(
          child: SizedBox(
            height: AppSizes.smallButton,
            child: context.isDesktop
                ? SecondaryButton.small(
                    label: TrConstants.clear.tr,
                    onPressed: onClearFilter,
                  )
                : IconButton.outlined(
                    onPressed: onClearFilter,
                    tooltip: TrConstants.clear.tr,
                    icon: Icon(
                      UIcons.regularRounded.cross,
                      size: 16,
                    ),
                  ),
          ),
        ),
        8.hspace,
        Expanded(
          child: SizedBox(
            height: AppSizes.smallButton,
            child: context.isDesktop
                ? PrimaryButton.small(
                    onPressed: onFilter,
                    label: TrConstants.applyFilter.tr,
                  )
                : IconButton.filled(
                    onPressed: onFilter,
                    icon: Icon(
                      UIcons.regularRounded.check,
                      size: 16,
                    ),
                    tooltip: TrConstants.applyFilter.tr,
                  ),
          ),
        ),
      ],
    );
  }
}
