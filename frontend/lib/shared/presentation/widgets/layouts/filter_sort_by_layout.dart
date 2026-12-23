import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class FilterSortByLayout extends StatelessWidget {
  final void Function()? onPopOverClose;
  final TextFieldState sortByTypeState;
  final SortBy selectedSortByType;
  final Function(String?)? onSelectedSortType;
  final Function() onSortOrderChange;
  final bool isAscending;
  final List<LabeledDropdownValue>? customSortByLists;

  const FilterSortByLayout({
    super.key,
    required this.onPopOverClose,
    required this.sortByTypeState,
    required this.selectedSortByType,
    required this.onSelectedSortType,
    required this.onSortOrderChange,
    required this.isAscending,
    this.customSortByLists,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              TrConstants.sort.tr,
              style: Get.textTheme.titleMedium,
            ),
            IconButton(
              onPressed: onPopOverClose,
              icon: Icon(
                UIcons.regularStraight.cross,
                size: 16,
              ),
            ),
          ],
        ),
        16.vspace,
        LabeledDropdown(
          dropDownState: sortByTypeState,
          labelName: TrConstants.sortBy.tr,
          hint: TrConstants.sortBy.tr,
          enableSearch: false,
          selectedValue: LabeledDropdownValue(
            id: selectedSortByType.id,
            name: selectedSortByType.name,
          ),
          items: customSortByLists ??
              sortByList
                  .map(
                    (e) => LabeledDropdownValue(
                      id: e.id,
                      name: e.name,
                    ),
                  )
                  .toList(),
          onSelected: onSelectedSortType,
          endIcon: isAscending
              ? UIcons.regularStraight.sort_amount_down
              : UIcons.regularStraight.sort_amount_up,
          endIconOnPressed: onSortOrderChange,
        )
      ],
    );
  }
}
