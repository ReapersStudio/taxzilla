import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/domain/resources/create_enquiry_type.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/create_enquiry_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/create_enquiry_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/action_drawer_header.dart';

class CreateEnquiryCard extends GetView<CreateEnquiryController> {
  final bool showCloseButton;
  final bool showBackButton;
  const CreateEnquiryCard({
    super.key,
    this.showCloseButton = true,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ActionDrawerHeader(
            title: TrConstants.createEnquiry.tr,
            showCloseButton: showCloseButton,
            showBackButton: showBackButton,
          ),
          16.vspace,
          SegmentedButton<CreateEnquiryType>(
            segments: CreateEnquiryType.values
                .map(
                  (e) => ButtonSegment<CreateEnquiryType>(
                    value: e,
                    label: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        e.name,
                      ),
                    ),
                  ),
                )
                .toList(),
            selected: <CreateEnquiryType>{controller.createType.value},
            onSelectionChanged: controller.onSelectCreateType,
            showSelectedIcon: false,
          ),
          16.vspace,
          const CreateEnquiryLayout()
        ],
      ),
    );
  }
}
