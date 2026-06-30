import 'package:get/get.dart';
import '../providers/api_client.dart';

class ChatRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<List<dynamic>> getConversations() async {
    try {
      final response = await _apiClient.get('/chat/conversations/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load conversations.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getMessages(int conversationId) async {
    try {
      final response = await _apiClient.get('/chat/conversations/$conversationId/messages/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load messages.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> sendMessage(int conversationId, String message) async {
    try {
      final response = await _apiClient.post('/chat/conversations/$conversationId/send/', data: {'text': message});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to send message.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> markAsRead(int conversationId) async {
    try {
      final response = await _apiClient.post('/chat/conversations/$conversationId/read/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to mark as read.');
      rethrow;
    }
  }
  
  Future<int> getUnreadCount() async {
    try {
      final response = await _apiClient.get('/chat/conversations/');
      final conversations = response.data as List;
      return conversations.fold<int>(0, (int total, c) => total + (c['unread_count'] as int? ?? 0));
    } catch (e) {
      Get.snackbar('Error', 'Failed to get unread count.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> getAblyAuth() async {
    try {
      final response = await _apiClient.get('/chat/auth/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to get Ably auth.');
      rethrow;
    }
  }
}
