import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class UsersDropdown extends GetView<UsersDropdownController> {
  final String? selectedValue;
  final Function(FilterUserData?) onSelected;
  final bool haveData;
  final String? name;

  const UsersDropdown({
    super.key,
    required this.onSelected,
    this.selectedValue,
    this.name,
    this.haveData = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButton(
        value: selectedValue,
        menuMaxHeight: 300,
        icon: const SizedBox(),
        underline: const SizedBox(),
        dropdownColor: Get.theme.cardColor,
        hint: Padding(
          padding: 8.allPadding,
          child: Text(
            haveData ? '${name ?? 'User'} Not Found' : '--',
            style: !haveData
                ? null
                : Get.textTheme.bodySmall
                    ?.copyWith(color: Get.theme.colorScheme.error),
          ),
        ),
        onChanged: (id) async => onSelected(await controller.getUserFromId(id)),
        items: controller.users.map(
          (item) {
            return DropdownMenuItem(
              value: item.id,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ProfilePicture.small(
                      image: item.profilePicture,
                    ),
                    8.hspace,
                    Text(
                      item.name,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.bodySmall,
                    )
                  ],
                ),
              ),
            );
          },
        ).toList(),
      ),
    );
  }
}
