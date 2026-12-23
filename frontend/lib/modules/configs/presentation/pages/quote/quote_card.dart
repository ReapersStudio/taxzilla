import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_quote_tab_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class QuoteCard extends GetView<ConfigsQuoteTabController> {
  const QuoteCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          16.vspace,
          SectionTitle(
            title: 'Quotes of the Day',
          ),
          16.vspace,
          controller.isInitializing.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : ConstrainedBox(
                  constraints: BoxConstraints(minWidth: context.width),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          16.vspace,
                          LabeledTextField(
                            fieldHintText: TrConstants.quoteOfTheDay.tr,
                            labelName: TrConstants.quoteOfTheDay.tr,
                            textFieldState: controller.quoteState.value,
                            minLines: 3,
                          ),
                          16.vspace,
                          Align(
                            alignment: Alignment.centerRight,
                            child: PrimaryButton.small(
                              label: TrConstants.update.tr,
                              isLoading: controller.isUpdatingQuotes.value,
                              onPressed: controller.updateQuote,
                            ),
                          ),
                          16.vspace,
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
