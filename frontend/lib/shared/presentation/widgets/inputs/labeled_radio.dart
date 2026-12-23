import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';

class LabeledRadio extends StatelessWidget {
  const LabeledRadio({
    super.key,
    required this.label,
    required this.padding,
    required this.groupValue,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final EdgeInsets padding;
  final FilterType? groupValue;
  final FilterType value;
  final void Function(FilterType?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (value != groupValue) {
          onChanged!(value);
        }
      },
      child: Padding(
        padding: padding,
        child: Row(
          children: <Widget>[
            Radio<FilterType>(
              groupValue: groupValue,
              value: value,
              onChanged: onChanged,
            ),
            Text(
              label,
              style: context.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
