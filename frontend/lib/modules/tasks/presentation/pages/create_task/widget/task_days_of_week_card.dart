import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/create_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

class TaskDaysOfWeekCard extends GetView<CreateTaskController> {
  final Function(int id) onSelectWeekDay;
  final List<int> selectedDays;

  const TaskDaysOfWeekCard({
    super.key,
    required this.onSelectWeekDay,
    required this.selectedDays,
  });

  @override
  Widget build(BuildContext context) {
    Color color =
        Get.isDarkMode ? AppColors.darkFillColor : AppColors.lightFillColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Days of Week',
          style: Get.textTheme.bodySmall,
        ),
        8.vspace,
        SizedBox(
          height: 68,
          width: context.width,
          child: ListView.builder(
            itemCount: controller.days.length,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              bool isSelectedDay =
                  selectedDays.any((e) => e == controller.days[index].id);

              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  overlayColor:
                      const WidgetStatePropertyAll(Colors.transparent),
                  onTap: () => onSelectWeekDay(controller.days[index].id),
                  child: CircleAvatar(
                    backgroundColor:
                        isSelectedDay ? Get.theme.colorScheme.primary : color,
                    child: Text(
                      controller.days[index].name,
                      style: Get.textTheme.bodyMedium?.copyWith(
                        color: isSelectedDay
                            ? Get.theme.colorScheme.onPrimary
                            : null,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
