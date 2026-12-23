import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:uicons/uicons.dart';

class MultiSelectCheckBox extends StatelessWidget {
  final String title;
  final bool initiallyExpanded;
  final bool nameBased;
  final List datas;
  final String? selectedValue;
  final List<String> selectedValues;
  final List<String>? selectedValuesId;
  final void Function(bool? value, String id, String? name)? onChanged;
  final Function()? onTap;
  final void Function(String? name)? onDeleted;

  const MultiSelectCheckBox({
    super.key,
    required this.title,
    this.initiallyExpanded = false,
    required this.datas,
    required this.onChanged,
    required this.selectedValues,
    this.selectedValuesId,
    required this.onTap,
    this.selectedValue,
    this.nameBased = false,
    this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: AppSizes.borderRadius.circularBorderRadius,
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AppSizes.button,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          title,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      if (selectedValues != []) ...[
                        Wrap(
                          direction: Axis.horizontal,
                          children: [
                            ...selectedValues.mapIndexed(
                              (i, e) => Padding(
                                padding: const EdgeInsets.only(
                                  right: 4.0,
                                  top: 4.0,
                                ),
                                child: Chip(
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  label: Text(
                                    e,
                                    style: context.textTheme.labelSmall,
                                  ),
                                  padding: EdgeInsets.zero,
                                  visualDensity: VisualDensity.compact,
                                  backgroundColor: Colors.transparent,
                                  onDeleted: onDeleted == null
                                      ? null
                                      : () => onDeleted!(e),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ]
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(
                    initiallyExpanded
                        ? UIcons.regularStraight.angle_small_up
                        : UIcons.regularStraight.angle_small_down,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (initiallyExpanded)
          GridView.builder(
            shrinkWrap: true,
            itemCount: datas.length,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: context.isMobile ? 1 : 2,
              childAspectRatio: 4,
            ),
            itemBuilder: (context, index) {
              return Center(
                child: CheckboxListTile(
                  value: nameBased
                      ? selectedValues.contains(
                          datas[index].name,
                        )
                      : selectedValuesId?.contains(
                          datas[index].id,
                        ),
                  title: Text(
                    datas[index].name ?? '',
                    style: context.textTheme.bodyMedium,
                  ),
                  onChanged: onChanged == null
                      ? null
                      : (value) => onChanged!(
                            value,
                            datas[index].id,
                            datas[index].name,
                          ),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              );
            },
          ),
      ],
    );
  }
}
