import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../providers/api_client.dart';

class AuthRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<User> getProfile() async {
    try {
      final response = await _apiClient.get('/auth/profile/');
      return User.fromJson(response.data);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile.');
      rethrow;
    }
  }
  
  Future<User> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.put('/auth/profile/', data: data);
      Get.snackbar('Success', 'Profile updated successfully.');
      return User.fromJson(response.data);
    } catch (e) {
      Get.snackbar('Error', 'Profile update failed.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> login({
    String? email,
    String? phone,
    String? password,
  }) async {
    try {
      final response = await _apiClient.post('/auth/login/', data: {
        if (email != null) 'email': email,
        if (phone != null) 'phone': phone,
        if (password != null) 'password': password,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Login failed. Please check your credentials.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> register({
    String? name,
    String? email,
    String? phone,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      final response = await _apiClient.post('/auth/register/', data: {
        if (name != null) 'name': name,
        if (email != null) 'email': email,
        if (phone != null) 'phone': phone,
        'password': password,
        'confirm_password': confirmPassword,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Registration failed.');
      rethrow;
    }
  }
  
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('refresh_token');
    await prefs.remove('user_id');
    await prefs.remove('user_name');
    await prefs.remove('user_mode');
    await prefs.remove('is_both_roles');
    await prefs.remove('provider_onboarding_draft');
    Get.offAllNamed('/login');
  }
  
  Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await _apiClient.post('/auth/forgot-password/', data: {'email': email});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to send reset email.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> verifyOTP(String email, String otp) async {
    try {
      final response = await _apiClient.post('/auth/verify-otp/', data: {
        'email': email,
        'otp': otp,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'OTP verification failed.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String otp,
    required String password,
    String? confirmPassword,
  }) async {
    try {
      final response = await _apiClient.post('/auth/reset-password/', data: {
        'email': email,
        'otp': otp,
        'password': password,
        if (confirmPassword != null) 'confirm_password': confirmPassword,
      });
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Password reset failed.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> changePassword(Map<String, dynamic> data) async {
    try {
      final response = await _apiClient.post('/auth/change-password/', data: data);
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Password change failed.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> searchUsers(String query) async {
    try {
      final response = await _apiClient.get('/auth/search/', queryParameters: {'q': query});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Search failed.');
      rethrow;
    }
  }
}
