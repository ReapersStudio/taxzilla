import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_radio.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/filter_sort_by_layout.dart';

class FilterCard extends StatelessWidget {
  final TextFieldState sortByTypeState;
  final FilterType? selectedFilterType;
  final SortBy selectedSortByType;
  final bool isAscending;
  final Function(FilterType? filter) onChangedFilter;
  final Function(String?)? onSelectedSortType;
  final Function() onFilter;
  final Function() onClear;
  final Function() onSortOrderChange;
  final void Function()? onPopOverClose;

  const FilterCard({
    super.key,
    required this.sortByTypeState,
    required this.onClear,
    required this.onFilter,
    this.selectedFilterType,
    required this.selectedSortByType,
    required this.isAscending,
    required this.onChangedFilter,
    this.onSelectedSortType,
    required this.onSortOrderChange,
    this.onPopOverClose,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: double.infinity,
            maxWidth: context.isDesktop ? context.width / 3 : context.width,
          ),
          child: Card(
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FilterSortByLayout(
                            onPopOverClose: onPopOverClose,
                            sortByTypeState: sortByTypeState,
                            selectedSortByType: selectedSortByType,
                            onSelectedSortType: onSelectedSortType,
                            onSortOrderChange: onSortOrderChange,
                            isAscending: isAscending,
                          ),
                          16.vspace,
                          Text(
                            TrConstants.filter.tr,
                            style: Get.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          16.vspace,
                          Flex(
                            crossAxisAlignment: context.isDesktop
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                            direction: context.isDesktop
                                ? Axis.horizontal
                                : Axis.vertical,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Text(
                                TrConstants.status.tr,
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              ...FilterType.values.map(
                                (e) {
                                  return LabeledRadio(
                                    label: e.name,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 5.0,
                                    ),
                                    value: e,
                                    groupValue: selectedFilterType,
                                    onChanged: onChangedFilter,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  FilterActionButtons(
                    onClearFilter: onClear,
                    onFilter: onFilter,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
