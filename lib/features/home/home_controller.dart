import '../../core/controllers/base_controller.dart';
import '../../core/routes/app_routes.dart';

class HomeController extends BaseController {
  int _selectedIndex = 0;
  String _userName = 'Waleed';

  int get selectedIndex => _selectedIndex;
  String get userName => _userName;

  @override
  void onInit() {
    super.onInit();
    // API calls and business logic initialization
    _loadUserData();
  }

  void _loadUserData() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    _userName = 'Ahsan'; // From API response
    updateUI();
  }

  void onBottomNavTap(int index) {
    _selectedIndex = index;
    updateUI();
  }

  void setUserName(String name) {
    _userName = name;
    updateUI();
  }

  // API Methods
  Future<void> fetchUserData() async {
    // API call to fetch user data
  }

  Future<void> fetchRideHistory() async {
    // API call to fetch ride history
  }

  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    // API call to update user profile
  }
}
