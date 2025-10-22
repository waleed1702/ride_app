import '../../core/controllers/base_controller.dart';
import '../../core/routes/app_routes.dart';
import 'splash_ui_logic.dart';

class SplashController extends BaseController {
  bool _isLoading = true;
  String _statusMessage = 'Initializing...';

  bool get isLoading => _isLoading;
  String get statusMessage => _statusMessage;

  @override
  void onInit() {
    super.onInit();
    // Initialize UI logic
    final uiLogic = SplashUILogic(controller: this);
    setUILogic(uiLogic);

    _initializeApp();
  }

  void _initializeApp() async {
    _updateStatus('Loading app data...');
    await Future.delayed(const Duration(seconds: 1));

    _updateStatus('Checking authentication...');
    await Future.delayed(const Duration(seconds: 1));

    _updateStatus('Ready!');
    await Future.delayed(const Duration(milliseconds: 500));

    // Navigate to home
    await navigateAndClearStack(AppRoute.home);
  }

  void _updateStatus(String message) {
    _statusMessage = message;
    updateUI();
  }
}
