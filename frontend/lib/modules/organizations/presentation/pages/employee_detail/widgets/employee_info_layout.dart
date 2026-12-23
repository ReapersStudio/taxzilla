import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_basic_info.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_contact_info.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_other_info.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class EmployeeInfoLayout extends GetView<EmployeeController> {
  const EmployeeInfoLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployee.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Row(
                  spacing: 12,
                  children: [
                    ProfilePicture.edit(
                      image: controller.employee?.value.user?.profilePicture,
                      isHovered: controller.isProfileHovered.value,
                      onHoveredProfile: controller.onHoveredProfilePicture,
                      onTap: controller.pickProfileImage,
                      radius: 32,
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            controller.nameState.text,
                            style: Get.textTheme.titleMedium,
                          ),
                          Text(
                            controller.emailState.text,
                            style: Get.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const EmployeeBasicInfo(),
                const EmployeeContactInfo(),
                const EmployeeOtherInfo(),
              ],
            ),
    );
  }
}
