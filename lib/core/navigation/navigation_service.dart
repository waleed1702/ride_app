import 'package:flutter/material.dart';
import 'package:ride_app/features/success/success_controller.dart';
import '../routes/app_routes.dart';
import '../controllers/base_controller.dart';
import 'simple_route_generator.dart';
import '../../features/splash/splash_controller.dart';
import '../../features/home/home_controller.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  final List<AppRoute> _routeStack = [];
  final Map<AppRoute, BaseController> _controllers = {};

  /// Get the current navigator context
  BuildContext? get currentContext => navigatorKey.currentContext;

  /// Get the current route from the stack
  AppRoute? get currentRoute =>
      _routeStack.isNotEmpty ? _routeStack.last : null;

  /// Get the current screen widget
  Widget? get currentScreen => _getScreen(currentRoute);

  /// Get controller for a specific route
  BaseController? getController(AppRoute route) {
    return _controllers[route];
  }

  /// Get the current active controller
  BaseController? get currentController {
    final route = currentRoute;
    return route != null ? _controllers[route] : null;
  }

  /// Navigate to a specific route
  Future<void> pushRoute(AppRoute route, {Object? arguments}) async {
    if (_controllers[route] == null) {
      _controllers[route] = _createControllerFromRoute(route);
    }

    _routeStack.add(route);

    if (currentContext != null) {
      await Navigator.of(currentContext!).pushNamed(
        route.path,
        arguments: arguments,
      );
    }
  }

  /// Navigate to a route and clear the stack
  Future<void> pushAndClearStack(AppRoute route, {Object? arguments}) async {
    _routeStack.clear();
    _controllers.clear();

    if (_controllers[route] == null) {
      _controllers[route] = _createControllerFromRoute(route);
    }

    _routeStack.add(route);

    if (currentContext != null) {
      await Navigator.of(currentContext!).pushNamedAndRemoveUntil(
        route.path,
        (route) => false,
        arguments: arguments,
      );
    }
  }

  /// Go back to previous route
  Future<void> goBack({Object? result}) async {
    if (_routeStack.length > 1) {
      _routeStack.removeLast();

      if (currentContext != null) {
        Navigator.of(currentContext!).pop(result);
      }
    }
  }

  /// Replace current route with new route
  Future<void> replaceRoute(AppRoute route, {Object? arguments}) async {
    if (_routeStack.isNotEmpty) {
      _routeStack.removeLast();
    }

    if (_controllers[route] == null) {
      _controllers[route] = _createControllerFromRoute(route);
    }

    _routeStack.add(route);

    if (currentContext != null) {
      await Navigator.of(currentContext!).pushReplacementNamed(
        route.path,
        arguments: arguments,
      );
    }
  }

  /// Get screen widget for a specific route
  Widget? _getScreen(AppRoute? route) {
    if (route == null) return null;

    final controller = _controllers[route];
    if (controller == null) return null;

    return controller.getScreen();
  }

  /// Create complete screen with controller, UI logic, and screen
  Widget createScreen(AppRoute route) {
    return SimpleRouteGenerator.createScreen(route);
  }

  /// Create controller for a specific route
  BaseController _createControllerFromRoute(AppRoute route) {
    switch (route) {
      case AppRoute.splash:
        return SplashController();
      case AppRoute.home:
        return HomeController();
      case AppRoute.success:
        return SuccessController();
      default:
        return SplashController(); // Default to splash controller
    }
  }

  /// Get route stack for debugging
  List<AppRoute> get routeStack => List.unmodifiable(_routeStack);

  /// Clear all routes and controllers
  void clearAll() {
    _routeStack.clear();
    _controllers.clear();
  }

  /// Check if a route exists in the stack
  bool hasRoute(AppRoute route) {
    return _routeStack.contains(route);
  }

  /// Get the number of routes in the stack
  int get stackLength => _routeStack.length;
}
