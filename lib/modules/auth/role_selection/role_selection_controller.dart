import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../routes/app_routes.dart';

class RoleSelectionController extends GetxController {
  
  void handleSelect(String role) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Set initial mode
    final initialMode = role == 'worker' ? 'worker' : 'client';
    await prefs.setString('user_mode', initialMode);
    
    final isCompleted = prefs.getBool('worker_onboarding_completed') ?? false;
    
    if (role == 'worker') {
      if (isCompleted) {
        // Get.toNamed('/worker-dashboard'); // To be implemented
        Get.toNamed(Routes.HOME);
      } else {
        // Get.toNamed('/worker-profile-setup'); // To be implemented
        Get.toNamed(Routes.HOME);
      }
    } else if (role == 'both') {
      await prefs.setBool('is_both_roles', true);
      Get.toNamed(Routes.HOME);
    } else {
      Get.toNamed(Routes.HOME);
    }
  }
}
