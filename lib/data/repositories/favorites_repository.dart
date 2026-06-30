import 'package:get/get.dart';
import '../providers/api_client.dart';

class FavoritesRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> toggle(int workerId) async {
    try {
      final response = await _apiClient.post('/auth/favorites/toggle/', data: {'worker_id': workerId});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to toggle favorite.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getMyFavorites() async {
    try {
      final response = await _apiClient.get('/auth/favorites/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load favorites.');
      rethrow;
    }
  }
}
