import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/card/hoverable_card.dart';
import 'package:uicons/uicons.dart';

class ServiceCard extends StatelessWidget {
  final String vertical;
  final String service;
  final String? serviceFor;
  final String? serviceRemark;
  final Function()? onEdit;
  final Function()? onClose;
  final bool isRemoving;

  const ServiceCard({
    super.key,
    required this.service,
    this.serviceFor,
    this.serviceRemark,
    required this.vertical,
    this.onClose,
    this.onEdit,
    this.isRemoving = false,
  });

  @override
  Widget build(BuildContext context) {
    return HoverableCard(
      child: Padding(
        padding: 8.allPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    vertical,
                    style: Get.theme.textTheme.labelMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                if (onEdit != null)
                  IconButton(
                    iconSize: 16,
                    onPressed: onEdit,
                    icon: Icon(UIcons.regularRounded.edit),
                  ),
                IconButton(
                  iconSize: 16,
                  onPressed: onClose,
                  icon: isRemoving
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(),
                        )
                      : Icon(UIcons.regularRounded.cross),
                ),
              ],
            ),
            Text(
              serviceRemark.isNotNullOrBlank
                  ? '$service / $serviceRemark'
                  : service,
            ),
            if (serviceFor.isNotNullOrBlank) ...[
              Text(serviceFor!, style: Get.theme.textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }
}
