import 'package:ride_app/core/app_colors.dart';
import '../../core/ui/base_screen.dart';
import 'package:flutter/material.dart';
import 'success_controller.dart';
import 'success_ui_logic.dart';

class SuccessScreen extends BaseScreen {
  const SuccessScreen({
    super.key,
    required SuccessController controller,
    required SuccessUILogic uiLogic,
  }) : super(controller: controller, uiLogic: uiLogic);

  SuccessController get homeController => controller as SuccessController;
  SuccessUILogic get homeUILogic => uiLogic as SuccessUILogic;

  @override
  void initIt(BaseScreenState state) {
    state.setShowAppBar(false);
    state.setBackgroundColor(AppColors.background);
  }

  @override
  Widget buildBody(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.primary.withOpacity(0.2),
                        Colors.transparent,
                      ],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                ),
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.2),
                  ),
                ),
                Container(
                  width: 80,
                  height: 80,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 45,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text(
              'Success',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Your ride has been booked successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 50),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () => controller.goBack(),
                child: const Text(
                  "Back",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
