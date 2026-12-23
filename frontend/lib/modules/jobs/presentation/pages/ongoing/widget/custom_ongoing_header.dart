import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_sort_by_types.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/ongoing/widget/ongoing_filter_card.dart';
import 'package:uicons/uicons.dart';

class CustomOngoingHeader extends GetView<OngoingController> {
  final JobHeaderType type;
  final JobSortByType? sortByType;
  final bool showFilter;
  final bool showHeader;

  const CustomOngoingHeader({
    super.key,
    required this.type,
    required this.showHeader,
    this.sortByType,
    this.showFilter = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final PopoverController popoverController =
          controller.controllers[type.id] as PopoverController;

      return controller.isFetchingJobs.value
          ? const SizedBox()
          : InkWell(
              onHover: (value) => controller.onHoverHeader(value, type),
              onTap: () {},
              child: Padding(
                padding: 8.allPadding,
                child: Row(
                  children: [
                    Expanded(
                        child: Text(
                      type.name,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    )),
                    if (showHeader &&
                        controller.hoveredHeader?.value == type) ...[
                      if (sortByType != null)
                        IconButton(
                          onPressed: () => controller.onTapSort(sortByType!),
                          icon: Icon(
                            controller.isAscending.value
                                ? UIcons.regularStraight.sort_amount_down
                                : UIcons.regularStraight.sort_amount_up,
                          ),
                          iconSize: 16,
                        ),
                      if (showFilter)
                        Popover(
                          asBarrier: true,
                          controller: popoverController,
                          direction: PopoverDirection.topWithCenterAligned,
                          onClose: popoverController.close,
                          popupBuilder: (context) {
                            return OngoingFilterCard(
                              headerType: type,
                              popoverController: popoverController,
                            );
                          },
                          child: IconButton(
                            onPressed: popoverController.show,
                            icon: Icon(
                              UIcons.regularStraight.filter,
                            ),
                            iconSize: 16,
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            );
    });
  }
}
