import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/process_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ProcessList extends GetView<ServiceController> {
  const ProcessList({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      title: TrConstants.jobDueDateConfiguration.tr,
      children: [
        const ProcessLayout(),
      ],
    );
  }
}
