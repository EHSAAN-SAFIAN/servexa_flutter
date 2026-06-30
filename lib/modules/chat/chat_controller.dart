import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/repositories/chat_repository.dart';

class ChatController extends GetxController {
  var conversations = <dynamic>[].obs;
  var messages = <dynamic>[].obs;
  var isLoading = false.obs;
  var selectedConversationId = Rxn<int>();
  var messageController = TextEditingController();

  final ChatRepository _chatRepository = ChatRepository();

  @override
  void onInit() {
    super.onInit();
    fetchConversations();
  }

  Future<void> fetchConversations() async {
    isLoading.value = true;
    try {
      conversations.value = await _chatRepository.getConversations();
    } catch (e) {
      Get.snackbar('Error', 'Failed to load conversations');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchMessages(int conversationId) async {
    selectedConversationId.value = conversationId;
    isLoading.value = true;
    try {
      messages.value = await _chatRepository.getMessages(conversationId);
      await _chatRepository.markAsRead(conversationId);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load messages');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty) return;
    if (selectedConversationId.value == null) {
      Get.snackbar('Error', 'No conversation selected');
      return;
    }

    final tempMessage = {
      'text': text,
      'is_me': true,
      'created_at': DateTime.now().toIso8601String(),
    };
    messages.add(tempMessage);
    messageController.clear();

    try {
      await _chatRepository.sendMessage(selectedConversationId.value!, text);
      await fetchMessages(selectedConversationId.value!);
    } catch (e) {
      Get.snackbar('Error', 'Failed to send message');
      messages.remove(tempMessage);
    }
  }

  void selectConversation(int conversationId) {
    fetchMessages(conversationId);
  }

  void refreshConversations() {
    fetchConversations();
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
