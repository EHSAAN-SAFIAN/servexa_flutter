import 'package:get/get.dart';
import '../providers/api_client.dart';

class NotificationRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<List<dynamic>> getNotifications() async {
    try {
      final response = await _apiClient.get('/notifications/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load notifications.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> markAsRead(int notificationId) async {
    try {
      final response = await _apiClient.patch('/notifications/$notificationId/', data: {'is_read': true});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to mark as read.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>?> markAllAsRead() async {
    try {
      final response = await _apiClient.post('/notifications/mark-all-read/');
      return response.data;
    } catch (e) {
      // Backend may not have this endpoint
      return null;
    }
  }
}
