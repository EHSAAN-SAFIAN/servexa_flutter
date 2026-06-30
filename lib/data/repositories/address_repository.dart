import 'package:get/get.dart';
import '../providers/api_client.dart';

class AddressRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<List<dynamic>> getAddresses() async {
    try {
      final response = await _apiClient.get('/auth/addresses/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load addresses.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> createAddress(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post('/auth/addresses/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to create address.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> updateAddress(int id, Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.patch('/auth/addresses/$id/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update address.');
      rethrow;
    }
  }
}
