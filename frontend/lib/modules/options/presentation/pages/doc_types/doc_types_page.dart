import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/widget/document_card.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/widgets/create_doc_type_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/widgets/doc_types_filter_card.dart';
import 'package:taxzilla_app/modules/options/presentation/pages/doc_types/widgets/doc_types_table.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/custom_drawer.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:uicons/uicons.dart';

class DocTypesPage extends GetView<DocTypesController> {
  const DocTypesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      body: GlassmorphicBody(
        child: Padding(
          padding: context.m.allPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: Text(
                        TrConstants.docTypes.tr,
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                      ),
                      child: Popover(
                        controller: controller.popoverController,
                        direction: PopoverDirection.center,
                        popupBuilder: (context) {
                          return controller.isDocumentPopOver.value
                              ? Container(
                                  constraints: BoxConstraints(
                                    maxHeight: double.infinity,
                                    maxWidth: context.isDesktop
                                        ? context.width / 3
                                        : context.width,
                                  ),
                                  child: const Card(
                                      elevation: 4,
                                      child:
                                          DocumentCard(showBackButton: false)),
                                )
                              : const DocTypesFilterCard();
                        },
                        child: IconButton(
                          onPressed: controller.openFilter,
                          icon: Icon(
                            UIcons.regularStraight.filter,
                          ),
                        ),
                      ),
                    ),
                    ShrinkablePrimaryButton(
                      onPressed: controller.isPermissionDenied.value
                          ? null
                          : controller.openDrawer,
                      label: 'New Doc Type',
                      icon: UIcons.regularRounded.plus,
                    ),
                  ],
                ),
              ),
              16.vspace,
              const Expanded(
                child: DocTypesTable(),
              ),
              if (!controller.isFetchingDocTypes.value &&
                  controller.docTypes.isEmpty)
                Expanded(
                  child: NoContentMessage(
                    title: 'No Document Types Found',
                    message: 'Retry with different filter.',
                    image: AppAssets.empty,
                    showBackButton: false,
                    actionButtonName: TrConstants.clearFilter.tr,
                    onPressed: controller.onFilterClear,
                  ),
                ),
            ],
          ),
        ),
      ),
      endDrawer: const CustomDrawer(
        content: CreateDocTypeCard(),
      ),
      onEndDrawerChanged: (value) => controller.clear(),
    );
  }
}
