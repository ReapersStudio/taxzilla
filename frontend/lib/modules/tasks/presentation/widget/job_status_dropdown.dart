import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class JobStatusDropdown extends StatelessWidget {
  final JobStatus? selectedJobStatus;
  final Function(JobStatus?) onSelectJobStatus;
  final List<JobStatus> items;

  const JobStatusDropdown({
    super.key,
    required this.onSelectJobStatus,
    required this.items,
    this.selectedJobStatus,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonTheme(
      alignedDropdown: true,
      child: DropdownButton(
        value: selectedJobStatus?.name,
        menuMaxHeight: 300,
        icon: const SizedBox(),
        underline: const SizedBox(),
        dropdownColor: Get.theme.cardColor,
        hint: Padding(
          padding: 8.allPadding,
          child: const Text('--'),
        ),
        onChanged: (val) =>
            onSelectJobStatus(items.firstWhereOrNull((e) => e.name == val)),
        items: items.map(
          (item) {
            return DropdownMenuItem(
              value: item.name,
              child: Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: 4.allPadding,
                  child: SizedBox(
                    height: AppSizes.smallButton,
                    width: 120,
                    child: Chip(
                      side: BorderSide.none,
                      label: Text(
                        item.name,
                        style: Get.theme.textTheme.bodySmall
                            ?.copyWith(color: Colors.black),
                      ),
                      color: WidgetStatePropertyAll(
                        Color(
                          int.parse('0xFF${item.color}'),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ).toList(),
      ),
    );
  }
}
