import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';

class CustomTabBar extends StatelessWidget {
  final EdgeInsetsGeometry? padding;

  final int selectedIndex;
  final TabController tabController;
  final List<String> tabs;

  final Function(bool, int) onSelected;

  const CustomTabBar({
    super.key,
    required this.selectedIndex,
    required this.tabController,
    required this.tabs,
    required this.onSelected,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: tabController,
      dividerColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      isScrollable: true,
      labelPadding: 4.horizontalPadding,
      padding: padding ?? 12.horizontalPadding,
      tabAlignment: TabAlignment.start,
      tabs: tabs
          .mapIndexed(
            (index, element) => ChoiceChip(
              label: Text(element),
              selected: selectedIndex == index,
              onSelected: (isSelected) => onSelected(isSelected, index),
            ),
          )
          .toList(),
    );
  }
}
