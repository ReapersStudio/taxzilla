import 'dart:math';

import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide Actions;
import 'package:get/get.dart';
import 'package:quick_actions/quick_actions.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/permission_controller.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/domain/resources/actions.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:ui_kit/nav/nav_rail/nav_bar_item.dart';
import 'package:uicons/uicons.dart';

class DashboardController extends GetxController {
  final PermissionController _permissionController;
  final AuthUsecase _authUsecase;
  final EventService _eventService;

  late GlobalKey<NavigatorState>? key;

  final RxInt selectedIndex = 0.obs;
  final RxBool canPop = false.obs;
  final RxBool isExtended = (Get.context?.isDesktop ?? false).obs;

  RxString currentRouteId = 'dashboard'.obs;
  RxString selectedGroupId = 'overview'.obs;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  final PopoverController popoverController = PopoverController();
  String? initialRoute;
  String? currentRoute;
  int id = Random().nextInt(100000);

  Rx<Permissions>? employeePermissions;

  RxList<NavGroup> railDestinations = <NavGroup>[
    NavGroup(
      id: 'overview',
      image: AppAssets.homeIcon,
      groupName: 'OVERVIEW',
      navItems: [
        NavItem(
          id: 'dashboard',
          title: 'Dashboard',
          location: AppRoutes.overview,
          iconData: UIcons.regularRounded.apps,
          selectedIconData: UIcons.solidRounded.apps,
        ),
      ],
    ),
  ].obs;

  RxBool isCheckingPermissions = false.obs;

  DashboardController(
      this._eventService, this._permissionController, this._authUsecase) {
    initialRoute = Get.currentRoute;
    key = Get.nestedKey(id);
  }

  @override
  void onInit() {
    super.onInit();

    if (GetPlatform.isAndroid || GetPlatform.isIOS) {
      setQuickActions();
    }

    _eventService.listenEvent(AppEvents.refreshPermissions, () {
      getPermissions();
    });

    getPermissions();
  }

  void getPermissions() async {
    final response = await _authUsecase.getUserId();

    String? userId = response.data;
    if (userId == null) return;

    isCheckingPermissions.value = true;
    Permissions? permissions = await _permissionController
        .getPermissions(userId, isEmployeePermission: false);

    setPermissions(permissions);
  }

  void setPermissions(Permissions? permissions) {
    if (permissions == null) {
      isCheckingPermissions.value = false;
      return;
    }
    railDestinations.value = [
      NavGroup(
        id: 'overview',
        image: AppAssets.homeIcon,
        groupName: 'OVERVIEW',
        navItems: [
          NavItem(
            id: 'dashboard',
            title: 'Dashboard',
            location: AppRoutes.overview,
            iconData: UIcons.regularRounded.apps,
            selectedIconData: UIcons.solidRounded.apps,
          ),
        ],
      ),
      if (permissions.work?.job?.access == true ||
          permissions.work?.task?.access == true ||
          permissions.sales?.enquiry?.access == true)
        NavGroup(
          id: 'work',
          image: AppAssets.workIcon,
          groupName: 'WORK',
          navItems: [
            if (permissions.sales?.enquiry?.access == true)
              NavItem(
                id: 'work.enquiries',
                title: 'Enquiries',
                location: AppRoutes.enquiries,
                iconData: UIcons.regularRounded.ticket,
                selectedIconData: UIcons.solidRounded.ticket,
              ),
            if (permissions.work?.job?.access == true)
              NavItem(
                id: 'work.ongoingJobs',
                title: 'Ongoing Jobs',
                location: AppRoutes.onGoingJobs,
                iconData: UIcons.regularRounded.business_time,
                selectedIconData: UIcons.solidRounded.business_time,
              ),
            if (permissions.work?.task?.access == true)
              NavItem(
                id: 'work.tasks',
                title: 'Tasks',
                location: AppRoutes.tasks,
                iconData: UIcons.regularRounded.list_check,
                selectedIconData: UIcons.solidRounded.list_check,
              ),
          ],
        ),
      if (permissions.external?.agent?.access == true ||
          permissions.clients?.document?.access == true ||
          permissions.clients?.account?.access == true ||
          permissions.clients?.client?.access == true)
        NavGroup(
          id: 'clients',
          image: AppAssets.clientsIcon,
          groupName: 'CLIENTS',
          navItems: [
            if (permissions.clients?.account?.access == true)
              NavItem(
                id: 'client.accounts',
                title: 'Business Accounts',
                location: AppRoutes.accounts,
                iconData: UIcons.regularRounded.building,
                selectedIconData: UIcons.solidRounded.building,
              ),
            if (permissions.clients?.client?.access == true)
              NavItem(
                id: 'client.clients',
                title: 'Client Users',
                location: AppRoutes.clients,
                iconData: UIcons.regularRounded.users,
                selectedIconData: UIcons.solidRounded.users,
              ),
            if (permissions.clients?.document?.access == true)
              NavItem(
                id: 'client.documents',
                title: 'Documents',
                location: AppRoutes.documents,
                iconData: UIcons.regularRounded.folder_tree,
                selectedIconData: UIcons.solidRounded.folder_tree,
              ),
            if (permissions.external?.agent?.access == true)
              NavItem(
                id: 'client.agents',
                title: 'Agents',
                location: AppRoutes.agents,
                iconData: UIcons.regularRounded.portrait,
                selectedIconData: UIcons.solidRounded.portrait,
              ),
          ],
        ),
      if (permissions.services?.service?.access == true ||
          permissions.services?.vertical?.access == true)
        NavGroup(
          id: 'services',
          image: AppAssets.servicesIcon,
          groupName: 'SERVICES',
          navItems: [
            if (permissions.services?.vertical?.access == true)
              NavItem(
                id: 'services.vertical',
                title: 'Verticals',
                location: AppRoutes.verticals,
                iconData: UIcons.regularRounded.vector,
                selectedIconData: UIcons.solidRounded.vector,
              ),
            if (permissions.services?.service?.access == true)
              NavItem(
                id: 'services',
                title: 'Services',
                location: AppRoutes.services,
                iconData: UIcons.regularRounded.mailbox,
                selectedIconData: UIcons.solidRounded.mailbox,
              ),
          ],
        ),
      if (permissions.organization?.department?.access == true ||
          permissions.organization?.designation?.access == true ||
          permissions.external?.vendor?.access == true ||
          permissions.organization?.employee?.access == true ||
          permissions.organization?.branch?.access == true)
        NavGroup(
          id: 'organizations',
          image: AppAssets.officeIcon,
          groupName: 'ORGANIZATIONS',
          navItems: [
            if (permissions.organization?.branch?.access == true)
              NavItem(
                id: 'organization.branches',
                title: 'Branches',
                location: AppRoutes.branches,
                iconData: UIcons.regularRounded.code_branch,
                selectedIconData: UIcons.solidRounded.code_branch,
              ),
            if (permissions.organization?.employee?.access == true)
              NavItem(
                id: 'organization.employees',
                title: 'Employees',
                location: AppRoutes.employees,
                iconData: UIcons.regularRounded.user,
                selectedIconData: UIcons.solidRounded.users,
              ),
            if (permissions.external?.vendor?.access == true)
              NavItem(
                id: 'organization.vendor',
                title: 'Vendors',
                location: AppRoutes.vendors,
                iconData: UIcons.regularRounded.comment_user,
                selectedIconData: UIcons.solidRounded.comment_user,
              ),
            if (permissions.organization?.designation?.access == true)
              NavItem(
                id: 'organization.designations',
                title: 'Designations',
                location: AppRoutes.designations,
                iconData: UIcons.regularRounded.chair_office,
                selectedIconData: UIcons.solidRounded.chair_office,
              ),
            if (permissions.organization?.department?.access == true)
              NavItem(
                id: 'organization.departments',
                title: 'Departments',
                location: AppRoutes.departments,
                iconData: UIcons.regularRounded.chart_tree,
                selectedIconData: UIcons.solidRounded.chart_tree,
              ),
          ],
        ),
      if (permissions.options?.district?.access == true ||
          permissions.options?.state?.access == true ||
          permissions.options?.country?.access == true ||
          permissions.options?.industry?.access == true ||
          permissions.options?.reason?.access == true ||
          permissions.organization?.migration?.access == true ||
          permissions.organization?.config?.access == true)
        NavGroup(
          id: 'settings',
          image: AppAssets.settingsIcon,
          groupName: 'SETTINGS',
          navItems: [
            if (permissions.organization?.config?.access == true)
              NavItem(
                id: 'settings.configs',
                title: 'Configs',
                location: AppRoutes.configs,
                iconData: UIcons.regularRounded.database,
                selectedIconData: UIcons.solidRounded.database,
              ),
            if (permissions.options?.docType?.access == true)
              NavItem(
                id: 'setting.docTypes',
                title: 'Doc Types',
                location: AppRoutes.docTypes,
                iconData: UIcons.regularRounded.add_document,
                selectedIconData: UIcons.solidRounded.add_document,
              ),
            if (permissions.options?.industry?.access == true)
              NavItem(
                id: 'settings.industry',
                title: 'Industry',
                location: AppRoutes.industries,
                iconData: UIcons.regularRounded.truck_container,
                selectedIconData: UIcons.solidRounded.truck_container,
              ),
            if (permissions.options?.passwordSite?.access == true)
              NavItem(
                id: 'settings.passwordSites',
                title: 'Password Sites',
                location: AppRoutes.passwordSites,
                iconData: UIcons.regularRounded.password,
                selectedIconData: UIcons.solidRounded.password,
              ),
            if (permissions.options?.reason?.access == true)
              NavItem(
                id: 'settings.reason',
                title: 'Reason',
                location: AppRoutes.reason,
                iconData: UIcons.regularRounded.receipt,
                selectedIconData: UIcons.solidRounded.receipt,
              ),
            if (permissions.options?.country?.access == true)
              NavItem(
                id: 'settings.country',
                title: 'Country',
                location: AppRoutes.countries,
                iconData: UIcons.regularRounded.world,
                selectedIconData: UIcons.solidRounded.world,
              ),
            if (permissions.options?.state?.access == true)
              NavItem(
                id: 'settings.state',
                title: 'State',
                location: AppRoutes.states,
                iconData: UIcons.regularRounded.marker,
                selectedIconData: UIcons.solidRounded.marker,
              ),
            if (permissions.options?.district?.access == true)
              NavItem(
                id: 'settings.district',
                title: 'District',
                location: AppRoutes.districts,
                iconData: UIcons.regularRounded.map_marker,
                selectedIconData: UIcons.solidRounded.map_marker,
              ),
            if (permissions.options?.vendorType?.access == true)
              NavItem(
                id: 'settings.vendorsType',
                title: 'Vendor Types',
                location: AppRoutes.vendorsType,
                iconData: UIcons.regularRounded.user_add,
                selectedIconData: UIcons.solidRounded.user_add,
              ),
          ],
        ),
    ];
    isCheckingPermissions.value = false;

    if (employeePermissions == null) {
      employeePermissions = permissions.obs;
      return;
    }
    employeePermissions!.value = permissions;
  }

  void updateCurrentRoute(String? currentRoute) {
    this.currentRoute = currentRoute;
    canPop.value = key?.currentState?.canPop() ?? false;
  }

  void onPressedExtendIcon() {
    isExtended.toggle();
  }

  void onItemTapped(NavItem navRailItem, {String? groupId}) {
    closeDrawer();
    currentRouteId.value = navRailItem.id;
    selectedGroupId.value = groupId ?? '';

    String location;
    if (navRailItem.id == 'profile') {
      location = AppRoutes.profile;
    } else {
      location = navRailItem.location;
    }

    if (currentRoute == AppRoutes.overview ||
        currentRoute == AppRoutes.dashboard) {
      Get.toNamed(location, id: id);
      closeDrawer();
      return;
    }

    if (location == AppRoutes.documents || location == AppRoutes.accounts) {
      _eventService.addEvent(AppEvents.documents);
    }

    Get.offNamed(location, id: id);
    closeDrawer();
  }

  void onBottomBarTapped(int value) {
    NavItem bottomBarItem = railDestinations[value].navItems.first;
    if (currentRouteId.value == bottomBarItem.id) {
      closeDrawer();
      return;
    }
    currentRouteId.value = bottomBarItem.id;
    selectedIndex.value = value;

    String location = bottomBarItem.location;

    if (currentRoute == AppRoutes.overview ||
        currentRoute == AppRoutes.dashboard) {
      Get.toNamed(location, id: id);
      closeDrawer();
      return;
    }
    Get.offNamed(location, id: id);
    closeDrawer();
  }

  void onTabNotification() {
    Get.toNamed(AppRoutes.notifications, id: id);
  }

  void onTapProfile() => onItemTapped(
        NavItem(
          location: AppRoutes.profile,
          iconData: UIcons.regularRounded.user,
          title: 'Profile',
          selectedIconData: UIcons.solidRounded.user,
          id: 'profile',
        ),
      );

  void closeDrawer() {
    if (scaffoldKey.currentState?.isDrawerOpen == true) {
      scaffoldKey.currentState?.closeDrawer();
    }
  }

  Future<void> setQuickActions() async {
    QuickActions actions = const QuickActions();

    actions.initialize((page) {
      Get.toNamed(page, id: id);
    });

    actions.setShortcutItems(Actions.values
        .map((e) =>
            ShortcutItem(type: e.id, localizedTitle: e.name, icon: e.icon))
        .toList());
  }

  void onTapPayments() {
    handleQuickAction('work.ongoingJobs',
        employeePermissions?.value.work?.job?.access == true);
  }

  void onTapDocuments() {
    handleQuickAction('client.documents',
        employeePermissions?.value.clients?.document?.access == true);
  }

  void openEnquiriesPage() {
    handleQuickAction('work.enquiries',
        employeePermissions?.value.sales?.enquiry?.access == true);
  }

  void onCreateEnquiry() {
    Get.toNamed(AppRoutes.newEnquiry, id: id);
  }

  void openCreateJobPage() {
    Get.toNamed(AppRoutes.createJob, id: id);
  }

  void openCreateTaskPage() {
    Get.toNamed(AppRoutes.createTask, id: id);
  }

  void handleQuickAction(String id, bool isHavePermission) {
    if (!isHavePermission) {
      return Get.context?.showError(TrConstants.permissionDeniedMessage.tr);
    }

    (String?, NavItem?)? item = getNavItemById(id);

    if (item?.$2 == null) return Get.context?.showError('No Page Found');

    return onItemTapped(item!.$2!, groupId: item.$1);
  }

  (String?, NavItem?)? getNavItemById(String id) {
    NavItem? item;
    String? groupId;

    for (var group in railDestinations) {
      for (var navItem in group.navItems) {
        if (navItem.id == id) {
          item = navItem;
          groupId = group.id;
          return (group.id, navItem);
        }
        continue;
      }
    }

    return (groupId, item);
  }
}
