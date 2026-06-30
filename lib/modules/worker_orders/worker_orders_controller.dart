import 'package:get/get.dart';
import '../../data/repositories/worker_repository.dart';

class WorkerOrdersController extends GetxController {
  var orders = <dynamic>[].obs;
  var isLoading = true.obs;
  var selectedFilter = 'All'.obs;

  final WorkerRepository _workerRepository = WorkerRepository();
  final filters = ['All', 'Pending', 'In Progress', 'Completed', 'Cancelled'];

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    isLoading.value = true;
    try {
      orders.value = await _workerRepository.getOrders();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders');
    } finally {
      isLoading.value = false;
    }
  }

  List<dynamic> get filteredOrders {
    if (selectedFilter.value == 'All') {
      return orders;
    }
    return orders.where((order) => order['status'] == selectedFilter.value).toList();
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }

  Future<void> acceptOrder(int orderId) async {
    try {
      await _workerRepository.acceptRejectOrder(orderId, 'accept');
      await fetchOrders();
      Get.snackbar('Success', 'Order accepted');
    } catch (e) {
      Get.snackbar('Error', 'Failed to accept order');
    }
  }

  Future<void> rejectOrder(int orderId) async {
    try {
      await _workerRepository.acceptRejectOrder(orderId, 'reject');
      await fetchOrders();
      Get.snackbar('Success', 'Order rejected');
    } catch (e) {
      Get.snackbar('Error', 'Failed to reject order');
    }
  }

  Future<void> updateOrderStage(int orderId, String stage) async {
    try {
      await _workerRepository.updateOrderStage(orderId, stage);
      await fetchOrders();
      Get.snackbar('Success', 'Order stage updated');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update order stage');
    }
  }

  void navigateToOrderDetail(int orderId) {
    Get.toNamed('/worker-order/$orderId');
  }

  void refreshOrders() {
    fetchOrders();
  }
}
