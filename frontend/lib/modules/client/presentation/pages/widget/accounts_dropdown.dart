import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class AccountsDropdown extends GetView<AccountsDropdownController> {
  final String? selectedValue;
  final Function(FilterUserData?) onSelected;

  const AccountsDropdown({
    super.key,
    required this.onSelected,
    this.selectedValue,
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
        onChanged: (id) async =>
            onSelected(await controller.getAccountFromId(id)),
        items: controller.accounts.map(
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
