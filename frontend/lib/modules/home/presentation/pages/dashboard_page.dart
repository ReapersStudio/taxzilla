import 'dart:io';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/home/presentation/utils/dashboard_navigation_observer.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/dashboard_appbar.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/taxzilla_nav_rail.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/navigation/on_generate_route.dart';
import 'package:ui_kit/nav/nav_rail/minimizable_nav_rail_body.dart';

class DashboardPage extends GetView<DashboardController> {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DefaultTabController(
        length: controller.railDestinations.length,
        initialIndex: controller.selectedIndex.value,
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (controller.currentRoute != AppRoutes.overview) {
              Get.offAllNamed(AppRoutes.overview, id: controller.id);
              true;
            } else {
              exit(0);
            }
          },
          child: Scaffold(
            key: controller.scaffoldKey,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(kToolbarHeight),
              child: Obx(
                () => DashboardAppbar(
                  onTabNotification: controller.onTabNotification,
                  canPop: controller.canPop.value,
                  onTapDp: controller.onTapProfile,
                  popoverController: controller.popoverController,
                  onTapEnquiry: controller.onCreateEnquiry,
                  onTapDocuments: controller.onTapDocuments,
                  onTapPayments: controller.onTapPayments,
                  onTapEnquiryToOngoing: controller.openEnquiriesPage,
                  onTapOngoing: controller.openCreateJobPage,
                  onTapTask: controller.openCreateTaskPage,
                  onTapLogo: () => controller.onItemTapped(
                    controller.railDestinations[0].navItems[0],
                    groupId: controller.railDestinations[0].id,
                  ),
                ),
              ),
            ),
            drawer: _buildNavRail(),
            body: Row(
              children: [
                if (!context.isMobile) _buildNavRail(),
                Expanded(
                  child: Navigator(
                    key: controller.key,
                    initialRoute: controller.initialRoute,
                    onGenerateRoute: onGenerateRoute,
                    reportsRouteUpdateToEngine: false,
                    observers: [
                      DashboardNavigationObserver(controller),
                      SentryNavigatorObserver(),
                    ],
                  ),
                ),
              ],
            ),
            bottomNavigationBar: context.isMobile
                ? Container(
                    color: context.theme.colorScheme.surface,
                    child: TabBar(
                      isScrollable:
                          controller.railDestinations.length > 5 ? true : false,
                      tabAlignment: controller.railDestinations.length > 5
                          ? TabAlignment.start
                          : null,
                      indicator: const BoxDecoration(),
                      indicatorColor: context.theme.colorScheme.primary,
                      tabs: [
                        ...controller.railDestinations.map(
                          (e) {
                            return Tab(
                              text: e.groupName,
                              icon: Icon(
                                controller.currentRouteId.value ==
                                        e.navItems.first.id
                                    ? e.navItems.first.selectedIconData
                                    : e.navItems.first.iconData,
                                size: 18,
                                color: controller.currentRouteId.value ==
                                        e.navItems.first.id
                                    ? context.theme.colorScheme.primary
                                    : context.theme.disabledColor,
                              ),
                              iconMargin: 10.bottomPadding,
                            );
                          },
                        ),
                      ],
                      onTap: controller.onBottomBarTapped,
                      labelStyle: context.textTheme.labelSmall,
                    ),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  Widget _buildNavRail() => Obx(
        () => TASNavRail(
          navItems: MinimizableNavRailBody(
            selectedGroupId: controller.selectedGroupId.value,
            destinations: controller.railDestinations,
            extended: controller.isExtended.value,
            onTapItem: controller.onItemTapped,
            selectedDestinationId: controller.currentRouteId.value,
          ),
          extended: controller.isExtended.value,
          onPressedExtendIcon: controller.onPressedExtendIcon,
        ),
      );
}
