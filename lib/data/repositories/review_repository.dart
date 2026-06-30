import 'package:get/get.dart';
import '../providers/api_client.dart';

class ReviewRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> submitReview({
    required int workerId,
    required int bookingId,
    required double rating,
    required String comment,
  }) async {
    try {
      final response = await _apiClient.post('/services/reviews/submit/', data: {
        'worker': workerId,
        'rating': rating,
        'comment': comment,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit review.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getWorkerReviews(int workerId) async {
    try {
      final response = await _apiClient.get('/services/reviews/worker/$workerId/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load reviews.');
      rethrow;
    }
  }
}
