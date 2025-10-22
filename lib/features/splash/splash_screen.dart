import '../../core/ui/base_screen.dart';
import 'package:flutter/material.dart';
import 'splash_controller.dart';
import 'splash_ui_logic.dart';

class SplashScreen extends BaseScreen {
  const SplashScreen({
    super.key,
    required SplashController controller,
    required SplashUILogic uiLogic,
  }) : super(controller: controller, uiLogic: uiLogic);

  SplashController get splashController => controller as SplashController;
  SplashUILogic get splashUILogic => uiLogic as SplashUILogic;

  @override
  void initIt(BaseScreenState state) {
    state.setShowAppBar(false);
    state.setBackgroundColor(splashUILogic.backgroundColor);
  }

  @override
  Widget buildBody(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.directions_car,
            size: splashUILogic.iconSize,
            color: splashUILogic.iconColor,
          ),
          const SizedBox(height: 20),
          Text(
            'Ride App',
            style: TextStyle(
              fontSize: splashUILogic.titleFontSize,
              fontWeight: FontWeight.bold,
              color: splashUILogic.textColor,
            ),
          ),
          const SizedBox(height: 20),
          const CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          ),
          const SizedBox(height: 20),
          Text(
            splashController.statusMessage,
            style: TextStyle(
              fontSize: splashUILogic.statusFontSize,
              color: splashUILogic.textColor.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}
