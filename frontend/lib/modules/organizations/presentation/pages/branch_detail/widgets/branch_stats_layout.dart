import 'dart:convert';

import 'package:flutter/material.dart' hide DataTable;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branch_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';

class BranchStatsLayout extends GetView<BranchController> {
  const BranchStatsLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const BackButton(),
              Expanded(
                child: SectionTitle(
                  title: TrConstants.overview.tr,
                ),
              ),
            ],
          ),
          16.vspace,
          SectionTitle(title: 'Employees'),
          16.vspace,
          controller.isFetchingEmployees.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : controller.employees.isEmpty
                  ? Center(
                      child: NoContentMessage(
                        title: 'No Employees Found',
                        message:
                            'Looks like no one working at ${controller.branch?.value.name} Branch!',
                        image: AppAssets.empty,
                        showBackButton: false,
                      ),
                    )
                  : DataTable(
                      data: controller.employees,
                      columns: getEmployeeColumns(),
                      cellBuilder: (employee, index, column) {
                        switch (column) {
                          case 'sno':
                            return (index + 1).toString();

                          case 'profile':
                            return jsonEncode({
                              'profile': employee.user?.profilePicture ?? '',
                              'name': employee.user?.name.fullName ?? '',
                            });

                          case 'user_type':
                            return employee.user?.isAgent == true
                                ? 'Agent'
                                : employee.user?.isClient == true
                                    ? 'Client'
                                    : 'Employee';

                          case 'email':
                            return employee.user?.email ?? '';

                          case 'phoneNumber':
                            return employee.user?.contactNumber?.countryCode !=
                                        null &&
                                    employee.user?.contactNumber?.number != null
                                ? '+${employee.user?.contactNumber?.countryCode} ${employee.user?.contactNumber?.number}'
                                : '';

                          default:
                            return employee.id;
                        }
                      },
                    ),
          16.vspace,
          if (controller.branch != null)
            AnimatedSwitcher(
              duration: 300.ms,
              child: SizedBox(
                width: Get.size.width,
                child: controller.branch?.value.isActive == true
                    ? ErrorButton(
                        label: TrConstants.deactivate.tr,
                        onPressed: controller.onActivateDeactivate,
                        isLoading: controller.isActivatingOrDeactivating.value,
                      )
                    : PrimaryButton(
                        label: TrConstants.activate.tr,
                        onPressed: controller.onActivateDeactivate,
                        isLoading: controller.isActivatingOrDeactivating.value,
                      ),
              ),
            ),
        ],
      ),
    );
  }

  List<GridColumn> getEmployeeColumns() => [
        DataGridColumn(
          width: 64,
          columnName: 'sno',
          label: 'S. No',
        ).toGridColumn(),
        DataGridColumn(
          columnName: 'profile',
          label: 'Name',
        ).toGridColumn(),
        DataGridColumn(
          columnName: 'user_type',
          label: 'User Type',
        ).toGridColumn(),
        DataGridColumn(
          columnName: 'email',
          label: 'E-mail',
        ).toGridColumn(),
        DataGridColumn(
          columnName: 'phoneNumber',
          label: 'Phone Number',
        ).toGridColumn(),
      ];
}
