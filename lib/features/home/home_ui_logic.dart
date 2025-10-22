import 'package:ride_app/widgets/custome_text_field.dart';
import 'package:ride_app/core/ui/base_ui_logic.dart';
import 'package:ride_app/core/app_colors.dart';
import 'package:flutter/material.dart';
import 'home_controller.dart';
import 'home_screen.dart';

class HomeUILogic extends BaseUILogic {
  // notifier
  final rideNotifier = ValueNotifier('');
  final isLoading = ValueNotifier(false);
  final isBotomSheet = ValueNotifier(false);
  final showRIdeNotifier = ValueNotifier(false);
  final packageNotifier = ValueNotifier('One-Way');

  // text feilds
  final pickupSetting = TextFieldSetting(
    controller: TextEditingController(),
    hintText: "Add pickup location",
    icon: Icons.location_on_outlined,
    iconSize: 22,
  );

  final destinationSetting = TextFieldSetting(
    controller: TextEditingController(),
    hintText: "Add destination",
    icon: Icons.navigation_outlined,
    iconSize: 22,
  );

  // UI Variables
  String _welcomeMessage = 'Welcome to Ride App';

  // Getters
  String get welcomeMessage => _welcomeMessage;

  HomeUILogic({required HomeController controller})
      : super(controller: controller) {
    destinationSetting.onTextChanged = (_) {
      checkAddress();
    };
    pickupSetting.onTextChanged = (_) {
      checkAddress();
    };
  }

  HomeController get homeController => controller as HomeController;

  @override
  void init() {
    _setupUI();
  }

  @override
  Widget getScreen() {
    return HomeScreen(controller: homeController, uiLogic: this);
  }

  void _setupUI() {
    _welcomeMessage = 'Hello, ${homeController.userName}';
  }

  void setLoading(bool loading) {
    isLoading.value = loading;
    updateUI();
  }

  void checkAddress() {
    showRIdeNotifier.value = pickupSetting.controller.text != '' &&
        destinationSetting.controller.text != '';
  }

  void setWelcomeMessage(String message) {
    _welcomeMessage = message;
    updateUI();
  }

  @override
  void handleUIAction(String action, {dynamic data}) {
    switch (action) {
      case 'bottom_nav_tap':
        homeController.onBottomNavTap(data);
        break;
    }
  }

  @override
  void updateUI() {}

  @override
  Map<String, dynamic> getUIData() {
    return {
      'isLoading': isLoading.value,
      'welcomeMessage': _welcomeMessage,
      'primaryColor': AppColors.textPrimary,
      'accentColor': AppColors.accent,
      'selectedIndex': homeController.selectedIndex,
      'userName': homeController.userName,
      'ride': rideNotifier.value,
      'package': packageNotifier.value
    };
  }

  @override
  void setUIData(String key, dynamic value) {
    switch (key) {
      case 'isLoading':
        setLoading(value);
        break;
      case 'welcomeMessage':
        setWelcomeMessage(value);
        break;
    }
  }

  @override
  void dispose() {
    try {
      isLoading.dispose();
      rideNotifier.dispose();
      isBotomSheet.dispose();
      pickupSetting.disable();
      packageNotifier.dispose();
      showRIdeNotifier.dispose();
      destinationSetting.disable();
    } catch (_) {}
  }
}
