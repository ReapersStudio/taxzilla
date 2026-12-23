import 'package:flutter/material.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';

class DashboardNavigationObserver extends NavigatorObserver {
  final DashboardController _dashboardController;

  DashboardNavigationObserver(this._dashboardController);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _dashboardController.updateCurrentRoute(route.settings.name);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _dashboardController.updateCurrentRoute(route.settings.name);
  }
}
