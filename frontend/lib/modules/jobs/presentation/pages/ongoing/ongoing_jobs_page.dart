import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/widgets/create_job_layout.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/widgets/jobs_table.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/table_with_footer.dart';
import 'package:uicons/uicons.dart';

class OngoingJobs extends StatefulWidget {
  const OngoingJobs({super.key});

  @override
  State<OngoingJobs> createState() => _OngoingJobsState();
}

class _OngoingJobsState extends State<OngoingJobs> {
  final OngoingController controller = Get.find();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getOngoingJobs();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.taskScaffoldKey,
      body: GlassmorphicBody(
        child: Padding(
          padding: context.m.allPadding,
          child: Obx(
            () {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          TrConstants.jobs.tr,
                          style: Get.textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (controller.isFilter) ...[
                        ShrinkableSecondaryButton(
                          icon: UIcons.regularRounded.cross_small,
                          label: TrConstants.clearFilter.tr,
                          onPressed: controller.onFilterClear,
                        ),
                        8.hspace,
                      ],
                      ShrinkablePrimaryButton(
                        onPressed: controller.isPermissionDenied.value
                            ? null
                            : controller.openEndDrawer,
                        label: 'New Job',
                        icon: UIcons.regularRounded.plus,
                      ),
                    ],
                  ),
                  16.vspace,
                  Expanded(
                    child: TableWithFooter(
                      table: JobsTable(
                        headers: ongoingJobHeaders,
                      ),
                      isEmpty: !controller.isFetchingJobs.value &&
                          controller.jobs.isEmpty,
                      emptyMessage: 'No Jobs Found',
                      clearFilter: controller.onFilterClear,
                      currentPage: controller.currentPage,
                      onFirstPage: controller.canGoToPreviousPage
                          ? () => controller.firstPage()
                          : null,
                      onLastPage: controller.canGoToNextPage
                          ? () => controller.lastPage()
                          : null,
                      onNextPage: controller.canGoToNextPage
                          ? () => controller.nextPage()
                          : null,
                      onPreviousPage: controller.canGoToPreviousPage
                          ? () => controller.previousPage()
                          : null,
                      onChangedRowsPerPage: controller.changedLimit,
                      selectedRowsPerPage:
                          controller.limit.value.toString().toRowsPerPage(),
                      rowsPerPageState: controller.rowsPerPageState.value,
                    ),
                  )
                ],
              );
            },
          ),
        ),
      ),
      endDrawer: const CustomDrawer(content: CreateJobLayout()),
      onEndDrawerChanged: controller.onEndDrawerChanged,
    );
  }
}
