import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/enquiry_sort_by_types.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/header_type.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/enquiries/widgets/enquiry_filter_card.dart';
import 'package:uicons/uicons.dart';

class EnquiryTableHeader extends GetView<EnquiriesController> {
  final HeaderType type;
  final EnquirySortByTypes? sortType;

  const EnquiryTableHeader({
    super.key,
    required this.type,
    this.sortType,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final PopoverController popoverController =
          controller.controllers[type.id] as PopoverController;

      return controller.isFetchingEnquiries.value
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
                      ),
                    ),
                    if (controller.hoveredHeader?.value == type) ...[
                      if (sortType != null)
                        IconButton(
                          onPressed: () => controller.onTapSort(sortType!),
                          icon: Icon(
                            controller.isAscending.value
                                ? UIcons.regularStraight.sort_amount_down
                                : UIcons.regularStraight.sort_amount_up,
                          ),
                          iconSize: 16,
                        ),
                      Popover(
                        asBarrier: true,
                        controller: popoverController,
                        direction: PopoverDirection.topWithCenterAligned,
                        onClose: popoverController.close,
                        popupBuilder: (context) {
                          return EnquiryFilterCard(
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
                    ]
                  ],
                ),
              ),
            );
    });
  }
}
