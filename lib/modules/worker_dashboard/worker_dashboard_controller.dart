import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/repositories/worker_repository.dart';

class WorkerDashboardController extends GetxController {
  var isAvailable = false.obs;
  var isLoading = true.obs;
  var earnings = 0.0.obs;
  var completedOrders = 0.obs;
  var pendingOrders = 0.obs;
  var rating = 0.0.obs;

  final WorkerRepository _workerRepository = WorkerRepository();

  @override
  void onInit() {
    super.onInit();
    fetchWorkerStatus();
    fetchWorkerStats();
  }

  Future<void> fetchWorkerStatus() async {
    try {
      final profile = await _workerRepository.getProfile();
      isAvailable.value = profile['is_online'] ?? false;
      rating.value = (profile['rating'] ?? 0).toDouble();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load worker status');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchWorkerStats() async {
    try {
      final stats = await _workerRepository.getStats();
      completedOrders.value = stats['completed_orders'] ?? 0;
      pendingOrders.value = stats['pending_orders'] ?? 0;
      earnings.value = (stats['total_earnings'] ?? 0).toDouble();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load statistics');
    }
  }

  Future<void> toggleAvailability() async {
    try {
      await _workerRepository.toggleAvailability(!isAvailable.value);
      isAvailable.value = !isAvailable.value;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update availability');
    }
  }

  void navigateToOrders() {
    Get.toNamed('/worker-orders');
  }

  void navigateToProfile() {
    Get.toNamed('/worker-profile-setup');
  }

  void navigateToSettings() {
    Get.toNamed('/worker-settings');
  }

  void navigateToEarnings() {
    Get.toNamed('/worker-earnings');
  }
}
