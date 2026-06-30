import 'dart:io';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/worker.dart';
import '../providers/api_client.dart';

class WorkerRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> getOnboardingProfile() async {
    try {
      final response = await _apiClient.get('/provider/onboarding/');
      return response.data;
    } catch (e) {
      if (e is DioException && e.response?.statusCode == 404) {
        final prefs = await SharedPreferences.getInstance();
        final stored = prefs.getString('provider_onboarding_draft');
        if (stored != null) {
          return {};
        }
      }
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> createOnboardingProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post('/provider/onboarding/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to create onboarding profile.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> updateOnboardingProfile(dynamic data) async {
    try {
      final response = await _apiClient.put('/provider/onboarding/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update onboarding profile.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> uploadAvatar(File file) async {
    try {
      final formData = FormData.fromMap({
        'avatar': await MultipartFile.fromFile(file.path),
      });
      final response = await _apiClient.upload('/workers/avatar/', formData);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to upload avatar.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> completeOnboardingProfile() async {
    try {
      final response = await _apiClient.post('/provider/onboarding/complete/');
      if (response.data['success'] == true || response.data['onboarding_completed'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('worker_onboarding_completed', true);
      }
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to complete onboarding.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> getProfile() async {
    try {
      final response = await _apiClient.get('/workers/profile/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load worker profile.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> setupProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post('/services/workers/setup/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to setup profile.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.put('/workers/profile/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> toggleAvailability(bool isOnline) async {
    try {
      final response = await _apiClient.patch('/workers/availability/', data: {'is_online': isOnline});
      Get.snackbar('Success', isOnline ? 'You are now available.' : 'You are now offline.');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Availability update failed.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getOrders() async {
    try {
      final response = await _apiClient.get('/workers/orders/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> acceptRejectOrder(int orderId, String action) async {
    try {
      final response = await _apiClient.patch('/workers/orders/$orderId/accept-reject/', data: {'action': action});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update order.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> updateOrderStage(int orderId, String stage) async {
    try {
      final response = await _apiClient.post('/workers/orders/$orderId/update-stage/', data: {'stage': stage});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update order stage.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> getEarnings() async {
    try {
      final response = await _apiClient.get('/workers/earnings/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load earnings.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> getStats() async {
    try {
      final response = await _apiClient.get('/workers/statistics/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load statistics.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> requestPayout(double amount) async {
    try {
      final response = await _apiClient.post('/workers/payouts/', data: {'amount': amount});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to request payout.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> submitVerification(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post('/workers/verification/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to submit verification.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getReviews() async {
    try {
      final response = await _apiClient.get('/workers/reviews/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load reviews.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> sendChatUpdate(int orderId, String message) async {
    try {
      final response = await _apiClient.post('/workers/chat/send/', data: {
        'order': orderId,
        'text': message,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to send chat update.');
      rethrow;
    }
  }
}
