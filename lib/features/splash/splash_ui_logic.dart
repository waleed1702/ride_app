import 'package:ride_app/core/routes/app_routes.dart';
import 'package:ride_app/core/app_colors.dart';
import '../../core/ui/base_ui_logic.dart';
import 'package:flutter/material.dart';
import 'splash_controller.dart';
import 'splash_screen.dart';

class SplashUILogic extends BaseUILogic {
  // UI Variables

  double _iconSize = 100.0;
  double _titleFontSize = 32.0;
  double _statusFontSize = 16.0;

  // Getters
  Color get backgroundColor => AppColors.background;
  Color get textColor => AppColors.textSecondary;
  Color get iconColor => AppColors.icon;
  double get iconSize => _iconSize;
  double get titleFontSize => _titleFontSize;
  double get statusFontSize => _statusFontSize;

  SplashUILogic({required SplashController controller})
      : super(controller: controller);

  SplashController get splashController => controller as SplashController;

  @override
  void init() {
    _setupUI();
    Future.delayed(const Duration(seconds: 2), () {
      splashController.navigateAndClearStack(AppRoute.home);
    });
  }

  @override
  Widget getScreen() {
    return SplashScreen(controller: splashController, uiLogic: this);
  }

  void _setupUI() {
    // Initialize UI variables
  }

  void setIconSize(double size) {
    _iconSize = size;
    updateUI();
  }

  void setTitleFontSize(double size) {
    _titleFontSize = size;
    updateUI();
  }

  void setStatusFontSize(double size) {
    _statusFontSize = size;
    updateUI();
  }

  @override
  void handleUIAction(String action, {dynamic data}) {
    // Splash screen doesn't handle user actions
  }

  @override
  void updateUI() {
    // Trigger UI update - this will be handled by the screen
  }

  @override
  Map<String, dynamic> getUIData() {
    return {
      'backgroundColor': AppColors.background,
      'textColor': AppColors.textSecondary,
      'iconColor': AppColors.icon,
      'iconSize': _iconSize,
      'titleFontSize': _titleFontSize,
      'statusFontSize': _statusFontSize,
      'isLoading': splashController.isLoading,
      'statusMessage': splashController.statusMessage,
    };
  }

  @override
  void setUIData(String key, dynamic value) {
    switch (key) {
      case 'iconSize':
        setIconSize(value);
        break;
      case 'titleFontSize':
        setTitleFontSize(value);
        break;
      case 'statusFontSize':
        setStatusFontSize(value);
        break;
    }
  }

  @override
  void dispose() {}
}
