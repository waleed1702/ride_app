import 'package:flutter/material.dart';
import 'package:ride_app/features/success/success_controller.dart';
import 'package:ride_app/features/success/success_screen.dart';
import 'package:ride_app/features/success/success_ui_logic.dart';
import '../routes/app_routes.dart';
import '../../features/splash/splash_controller.dart';
import '../../features/splash/splash_ui_logic.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/home/home_controller.dart';
import '../../features/home/home_ui_logic.dart';
import '../../features/home/home_screen.dart';

/// Simple route generator that automatically creates screens based on AppRoute enum
/// Just add your route to AppRoute enum and follow the naming convention:
/// - {RouteName}Controller
/// - {RouteName}UILogic
/// - {RouteName}Screen
class SimpleRouteGenerator {
  static Widget createScreen(AppRoute route) {
    switch (route) {
      case AppRoute.splash:
        return _createSplashScreen();
      case AppRoute.home:
        return _createHomeScreen();
      case AppRoute.login:
        return _createLoginScreen();
      case AppRoute.success:
        return _createRegisterScreen();
      default:
        return const Scaffold(
          body: Center(
            child: Text('Route not implemented yet'),
          ),
        );
    }
  }

  // Splash Screen
  static Widget _createSplashScreen() {
    final controller = SplashController();
    final uiLogic = SplashUILogic(controller: controller);
    controller.setUILogic(uiLogic);
    uiLogic.init();
    return SplashScreen(controller: controller, uiLogic: uiLogic);
  }

  // Home Screen
  static Widget _createHomeScreen() {
    final controller = HomeController();
    final uiLogic = HomeUILogic(controller: controller);
    controller.setUILogic(uiLogic);
    uiLogic.init();
    return HomeScreen(controller: controller, uiLogic: uiLogic);
  }

  // Placeholder screens for other routes
  static Widget _createLoginScreen() {
    return const Scaffold(
      body: Center(
        child: Text('Login Screen - Not implemented yet'),
      ),
    );
  }

  static Widget _createRegisterScreen() {
    final controller = SuccessController();
    final uiLogic = SuccessUILogic(controller: controller);
    controller.setUILogic(uiLogic);
    uiLogic.init();
    return SuccessScreen(controller: controller, uiLogic: uiLogic);
  }
}
