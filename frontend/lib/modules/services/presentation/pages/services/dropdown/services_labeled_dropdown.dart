import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/custom_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:uicons/uicons.dart';

class ServicesLabeledDropdown extends GetView<ServicesDropdownController> {
  final String labelName;
  final String hint;
  final TextStyle? hintStyle;
  final TextFieldState dropdownState;
  final Service? selectedValue;
  final String? valueName;
  final Function(Service?) onSelected;
  final Function()? onClear;
  final Function()? onAddService;
  final bool isRequired;
  final bool enabled;
  final bool enableFilter;
  final bool showLabelName;
  final bool showApprovedServiceOnly;
  final bool? showTrailingIcon;
  final Designation? designation;
  final Branch? branch;
  final String? vertical;
  final Color? inputDecorationThemeColor;

  const ServicesLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.branch,
    this.hintStyle,
    this.valueName,
    this.designation,
    this.onClear,
    this.selectedValue,
    this.vertical,
    this.isRequired = false,
    this.showLabelName = true,
    this.showApprovedServiceOnly = false,
    this.showTrailingIcon,
    this.enabled = true,
    this.enableFilter = false,
    this.onAddService,
    this.inputDecorationThemeColor,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: controller.getServiceFromId(selectedValue?.id),
      builder: (context, snapshot) {
        return Obx(
          () {
            Service? selectedService = snapshot.data;
            bool isFetching = controller.isFetchingServices.value ||
                snapshot.connectionState == ConnectionState.waiting;

            List<Service> services = showApprovedServiceOnly
                ? controller.services
                    .where((e) => e.isApproved == true)
                    .toList()
                : controller.services;

            List<Service> items = vertical == null
                ? services
                : services.where((e) => e.vertical?.id == vertical).toList();

            return LabeledDropdown(
              hint: hint,
              hintStyle: hintStyle,
              labelName: labelName,
              showLabelName: showLabelName,
              isRequired: isRequired,
              enableFilter: enableFilter,
              enabled: enabled,
              dropDownState: dropdownState,
              inputDecorationThemeColor: inputDecorationThemeColor,
              onClear: onClear,
              isLoading: isFetching,
              selectedValue: selectedService?.toLabeledDropdownValue(),
              showTrailingIcon: showTrailingIcon ??
                  !isFetching && selectedService != null && onClear != null,
              onChanged: (val) =>
                  controller.onChangeServiceDropdown(val, vertical: vertical),
              items: items
                  .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                  .toList(),
              onSelected: (id) async =>
                  onSelected(await controller.getServiceFromId(id)),
              onAddButtonClicked: onAddService,
              addButton: onAddService == null
                  ? null
                  : CustomDropdownMenuEntry(
                      value: '',
                      label: 'Add Service',
                      leadingIcon: Icon(UIcons.regularRounded.add),
                    ),
            );
          },
        );
      },
    );
  }
}
