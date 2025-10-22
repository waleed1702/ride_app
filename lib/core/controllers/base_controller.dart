import 'package:flutter/material.dart';
import '../navigation/navigation_service.dart';
import '../routes/app_routes.dart';
import '../ui/base_ui_logic.dart';

abstract class BaseController {
  final NavigationService _navigationService = NavigationService();
  BaseUILogic? _uiLogic;

  /// Get the current navigation service
  NavigationService get navigationService => _navigationService;

  /// Get the UI logic instance
  BaseUILogic? get uiLogic => _uiLogic;

  /// Set the UI logic instance
  void setUILogic(BaseUILogic uiLogic) {
    _uiLogic = uiLogic;
  }

  /// Get the current screen widget
  Widget getScreen() {
    if (_uiLogic != null) {
      return _uiLogic!.getScreen();
    }
    return const Scaffold(
      body: Center(
        child: Text('No UI Logic attached'),
      ),
    );
  }

  /// Navigate to a specific route
  Future<void> navigateTo(AppRoute route, {Object? arguments}) async {
    await _navigationService.pushRoute(route, arguments: arguments);
  }

  /// Navigate to a route and clear the stack
  Future<void> navigateAndClearStack(AppRoute route,
      {Object? arguments}) async {
    await _navigationService.pushAndClearStack(route, arguments: arguments);
  }

  /// Go back to previous route
  Future<void> goBack({Object? result}) async {
    await _navigationService.goBack(result: result);
  }

  /// Replace current route with new route
  Future<void> replaceRoute(AppRoute route, {Object? arguments}) async {
    await _navigationService.replaceRoute(route, arguments: arguments);
  }

  /// Get controller for a specific route
  BaseController? getController(AppRoute route) {
    return _navigationService.getController(route);
  }

  /// Get the current route
  AppRoute? get currentRoute => _navigationService.currentRoute;

  /// Check if a route exists in the stack
  bool hasRoute(AppRoute route) {
    return _navigationService.hasRoute(route);
  }

  /// Get the number of routes in the stack
  int get stackLength => _navigationService.stackLength;

  /// Initialize the controller (override in child classes)
  void onInit() {}

  /// Dispose the controller (override in child classes)
  void onDispose() {}

  /// Called when the controller becomes active
  void onActive() {}

  /// Called when the controller becomes inactive
  void onInactive() {}

  /// Update UI through UI logic
  void updateUI() {
    _uiLogic?.updateUI();
  }

  /// Handle UI action through UI logic
  void handleUIAction(String action, {dynamic data}) {
    _uiLogic?.handleUIAction(action, data: data);
  }
}
