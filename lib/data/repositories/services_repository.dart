import 'package:get/get.dart' hide Worker;
import '../models/category.dart';
import '../models/worker.dart';
import '../providers/api_client.dart';

class ServicesRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<List<Category>> getCategories() async {
    try {
      final response = await _apiClient.get('/services/categories/');
      return (response.data as List).map((json) => Category.fromJson(json)).toList();
    } catch (e) {
      // Let the caller handle errors
      rethrow;
    }
  }
  
  Future<List<Worker>> getWorkers({int? categoryId, String? query}) async {
    try {
      final Map<String, dynamic> params = {};
      if (categoryId != null) params['category'] = categoryId;
      if (query != null) params['search'] = query;
      
      final response = await _apiClient.get('/services/workers/', queryParameters: params);
      return (response.data as List).map((json) => Worker.fromJson(json)).toList();
    } catch (e) {
      // Let the caller handle errors
      rethrow;
    }
  }
  
  Future<Worker> getWorkerDetail(int workerId) async {
    try {
      final response = await _apiClient.get('/services/workers/$workerId/');
      return Worker.fromJson(response.data);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load worker details.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> searchServices(String query) async {
    try {
      final response = await _apiClient.get('/services/search/', queryParameters: {'q': query});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Search failed.');
      rethrow;
    }
  }
}
