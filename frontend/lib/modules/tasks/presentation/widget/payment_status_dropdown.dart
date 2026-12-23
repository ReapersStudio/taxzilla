import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_payment_status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class PaymentStatusDropdown extends StatelessWidget {
  final TaskPaymentStatus? selectedPaymentStatus;
  final Function(TaskPaymentStatus?) onSelectTaskPaymentStatus;

  const PaymentStatusDropdown({
    super.key,
    required this.onSelectTaskPaymentStatus,
    this.selectedPaymentStatus,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton(
      value: selectedPaymentStatus?.id,
      menuMaxHeight: 300,
      icon: const SizedBox(),
      underline: const SizedBox(),
      dropdownColor: Get.theme.cardColor,
      hint: Padding(
        padding: 8.allPadding,
        child: const Text('--'),
      ),
      onChanged: (id) => onSelectTaskPaymentStatus(id.toTaskPaymentStatus),
      items: TaskPaymentStatus.values.map(
        (item) {
          return DropdownMenuItem(
            onTap: () {},
            value: item.id,
            child: Align(
              alignment: Alignment.center,
              child: Padding(
                padding: 4.allPadding,
                child: SizedBox(
                  height: AppSizes.smallButton,
                  width: 100,
                  child: Chip(
                    side: BorderSide.none,
                    color: WidgetStatePropertyAll(item.color),
                    label: Text(
                      item.name,
                      style: Get.theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.black),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ).toList(),
    );
  }
}
