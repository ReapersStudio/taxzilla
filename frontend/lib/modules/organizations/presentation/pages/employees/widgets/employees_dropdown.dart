import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class EmployeesDropdown extends StatefulWidget {
  final String? selectedValue;
  final Function(FilterUserData?) onSelected;
  final String? name;
  final bool haveData;
  final List<UserRole>? roles;
  final int? hash;

  const EmployeesDropdown({
    super.key,
    required this.onSelected,
    this.selectedValue,
    this.name,
    this.haveData = false,
    this.roles,
    this.hash,
  });

  @override
  State<EmployeesDropdown> createState() => _EmployeesDropdownState();
}

class _EmployeesDropdownState extends State<EmployeesDropdown> {
  EmployeesDropdownController controller = Get.find();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getEmployees(roles: widget.roles);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      List<FilterUserData> employees = controller.employeesData(widget.roles);

      return DropdownButton(
        value: widget.selectedValue,
        menuMaxHeight: 300,
        icon: const SizedBox(),
        underline: const SizedBox(),
        dropdownColor: Get.theme.cardColor,
        hint: Padding(
          padding: 8.allPadding,
          child: Text(
            widget.haveData ? '${widget.name} not found' : '--',
            style: !widget.haveData
                ? null
                : Get.textTheme.bodySmall
                    ?.copyWith(color: Get.theme.colorScheme.error),
          ),
        ),
        onChanged: (id) async =>
            widget.onSelected(await controller.getEmployeeFromId(id)),
        items: employees.map(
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
      );
    });
  }
}
