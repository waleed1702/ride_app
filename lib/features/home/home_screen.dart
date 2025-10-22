import 'package:ride_app/core/routes/app_routes.dart';
import 'package:ride_app/widgets/custome_text_field.dart';
import 'package:ride_app/core/app_colors.dart';
import '../../core/ui/base_screen.dart';
import 'package:flutter/material.dart';
import 'home_controller.dart';
import 'home_ui_logic.dart';

class HomeScreen extends BaseScreen {
  const HomeScreen({
    super.key,
    required HomeController controller,
    required HomeUILogic uiLogic,
  }) : super(controller: controller, uiLogic: uiLogic);

  HomeController get homeController => controller as HomeController;
  HomeUILogic get homeUILogic => uiLogic as HomeUILogic;

  @override
  void initIt(BaseScreenState state) {
    state.setBackgroundColor(AppColors.background);
    state.setAppBarTitle(homeUILogic.welcomeMessage);
    state.setAppBarBackgroundColor(Colors.transparent);
    state.setAppBarForegroundColor(AppColors.textSecondary);
  }

  @override
  Widget buildBody(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: homeUILogic.isLoading,
      builder: (_, isLoading, __) {
        return Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Where do you\nwant to go?",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // --- Input Fields ---
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        CustomTextField(setting: homeUILogic.pickupSetting),
                        const SizedBox(height: 10),
                        CustomTextField(
                            setting: homeUILogic.destinationSetting),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildToggleButton("One-Way"),
                        const SizedBox(width: 12),
                        _buildToggleButton("Return"),
                      ],
                    ),
                  ),
                  const Spacer(),

                  // --- Ride Options ---
                  ValueListenableBuilder(
                      valueListenable: homeUILogic.showRIdeNotifier,
                      builder: (_, showRIdeNotifier, __) {
                        return showRIdeNotifier == true
                            ? SizedBox(
                                height: 140,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    _buildRideCard("Car", "PKR 500"),
                                    _buildRideCard("Bike", "PKR 300"),
                                    _buildRideCard("Premium", "PKR 800"),
                                  ],
                                ),
                              )
                            : const SizedBox();
                      }),

                  const SizedBox(height: 10),
                ],
              ),
            ),
            if (isLoading)
              Container(
                color: Colors.black
                    .withOpacity(0.5), // Semi-transparent background
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ),
            ValueListenableBuilder(
              valueListenable: homeUILogic.isBotomSheet,
              builder: (_, isBotomSheet, __) {
                return isBotomSheet == true
                    ? _buildBottomSheet()
                    : const SizedBox();
              },
            )
          ],
        );
      },
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      color: Colors.black.withOpacity(0.5), // Semi-transparent background
      child: Column(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => homeUILogic.isBotomSheet.value = false,
            ),
          ),
          Container(
            height: 290,
            decoration: const BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(height: 5),
                  Container(
                    height: 5,
                    width: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildRow(
                    'Pick-up',
                    homeUILogic.pickupSetting.controller.text,
                  ),
                  const SizedBox(height: 20),
                  _buildRow(
                    'Destinatoim',
                    homeUILogic.destinationSetting.controller.text,
                  ),
                  const SizedBox(height: 20),
                  _buildRow(
                    'Ride',
                    homeUILogic.rideNotifier.value,
                  ),
                  const SizedBox(height: 20),
                  _buildRow(
                    'Route',
                    homeUILogic.packageNotifier.value,
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      homeUILogic.setLoading(true);
                      homeUILogic.isBotomSheet.value = true;
                      Future.delayed(const Duration(seconds: 3)).then(
                          (value) => controller.navigateTo(AppRoute.success));
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text("Confirm Booking"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Text(value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildToggleButton(String label) {
    return ValueListenableBuilder(
      valueListenable: homeUILogic.packageNotifier,
      builder: (_, packageNotifie, __) {
        bool isSelected = packageNotifie == label;
        return Expanded(
          child: GestureDetector(
            onTap: () async {
              homeUILogic.packageNotifier.value = label;
              homeUILogic.setLoading(true);
              Future.delayed(const Duration(seconds: 2))
                  .then((value) => homeUILogic.setLoading(false));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.card,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.black : AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRideCard(
    String title,
    String price,
  ) {
    return ValueListenableBuilder(
      valueListenable: homeUILogic.rideNotifier,
      builder: (_, rideNotifier, __) {
        bool isActive = rideNotifier == title;
        return GestureDetector(
          onTap: () async {
            homeUILogic.rideNotifier.value = title;
            homeUILogic.setLoading(true);
            Future.delayed(const Duration(seconds: 3)).then((_) {
              homeUILogic.setLoading(false);
              homeUILogic.isBotomSheet.value = true;
            });
          },
          child: Container(
            width: 140,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                width: 2,
                color: isActive ? AppColors.primary : Colors.transparent,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(Icons.airline_seat_recline_normal,
                        color: AppColors.icon, size: 18),
                    Text(
                      price,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
