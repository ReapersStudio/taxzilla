import 'package:flutter/material.dart' hide DataTable;
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/required_docs_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_permission_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_grid_column.dart';
import 'package:taxzilla_app/shared/presentation/widgets/table/data_table.dart';
import 'package:uicons/uicons.dart';

class RequiredDocsPage extends GetView<RequiredDocsController> {
  const RequiredDocsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 16.allPadding,
      child: Obx(
        () => Column(
          children: [
            SectionTitle(
              title: TrConstants.requiredDocuments.tr,
              trailing: ShrinkablePrimaryButton(
                icon: UIcons.regularRounded.plus,
                onPressed: controller.isPermissionDenied.value
                    ? null
                    : controller.onAdd,
                label: TrConstants.addRequiredDoc.tr,
              ),
            ),
            16.vspace,
            controller.isFetchingRequiredDocs.value
                ? const Center(
                    child: CircularProgressIndicator.adaptive(),
                  )
                : controller.isPermissionDenied.value
                    ? const SingleChildScrollView(
                        child: Center(
                          child: NoPermissionMessage(),
                        ),
                      )
                    : DataTable(
                        columns: getRequiredDocsColumn(
                          controller.isUpdatingColumnWidth.value
                              ? {}
                              : controller.columnWidths,
                        ),
                        isEmpty: controller.requiredDocs.isEmpty,
                        data: controller.requiredDocs,
                        onColumnResizeUpdate: controller.onColumnResizeUpdate,
                        onCellTap: (e) {},
                        onEdit: controller.onEdit,
                        onDelete: controller.onDeleteDoc,
                        cellBuilder: (recurDoc, index, column) {
                          switch (column) {
                            case 'sno':
                              return controller.getIndexValue(index + 1);
                            case 'docType':
                              return controller
                                      .requiredDocs[index].docType?.name ??
                                  '';
                            case 'note':
                              return controller.requiredDocs[index].note ?? '';

                            case 'mandatory':
                              return controller
                                          .requiredDocs[index].isMandatory ==
                                      true
                                  ? 'Mandatory'
                                  : 'Optional';

                            default:
                              return recurDoc.docType?.id;
                          }
                        },
                      ),
            if (!controller.isFetchingRequiredDocs.value &&
                controller.requiredDocs.isEmpty)
              Expanded(
                child: NoContentMessage(
                  title: 'No Required Documnets Found',
                  message: 'Retry with different filter.',
                  image: AppAssets.empty,
                  showBackButton: false,
                  actionButtonName: TrConstants.clearFilter.tr,
                  onPressed: null,
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<GridColumn> getRequiredDocsColumn(Map<String, double> widths) => [
        DataGridColumn(
          width: widths['sno'] ?? double.nan,
          columnName: 'sno',
          label: 'S.No',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['docType'] ?? double.nan,
          columnName: 'docType',
          label: 'Doc Type',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['note'] ?? double.nan,
          columnName: 'note',
          label: 'Note',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['mandatory'] ?? double.nan,
          columnName: 'mandatory',
          label: 'Mandatory',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['edit'] ?? double.nan,
          columnName: 'edit',
          label: 'Edit',
        ).toGridColumn(),
        DataGridColumn(
          width: widths['delete'] ?? double.nan,
          columnName: 'delete',
          label: 'Delete',
        ).toGridColumn(),
      ];
}
