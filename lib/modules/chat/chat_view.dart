import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';

class MockChatController extends GetxController {
  final TextEditingController messageController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  
  var messages = <ChatMessage>[].obs;
  var isConnected = true.obs;
  var isTyping = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load some mock messages
    messages.addAll([
      ChatMessage(text: "Hi Alex, are you on your way?", timestamp: DateTime.now().subtract(const Duration(minutes: 10)), isMe: true),
      ChatMessage(text: "Yes, I'm just 5 minutes away. I'll be there soon!", timestamp: DateTime.now().subtract(const Duration(minutes: 8)), isMe: false),
      ChatMessage(text: "Great, thanks!", timestamp: DateTime.now().subtract(const Duration(minutes: 5)), isMe: true),
    ]);
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;
    
    final text = messageController.text;
    messages.add(ChatMessage(text: text, timestamp: DateTime.now(), isMe: true));
    messageController.clear();
    
    // Auto scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
    
    // Mock response
    Future.delayed(const Duration(seconds: 2), () {
      isTyping.value = true;
      Future.delayed(const Duration(seconds: 2), () {
        isTyping.value = false;
        messages.add(ChatMessage(text: "Thanks for the update!", timestamp: DateTime.now(), isMe: false));
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      });
    });
  }

  @override
  void onClose() {
    messageController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}

class ChatMessage {
  final String text;
  final DateTime timestamp;
  final bool isMe;
  ChatMessage({required this.text, required this.timestamp, required this.isMe});
}

class ChatView extends GetView<MockChatController> {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockChatController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          _buildHeader(context),

          // Messages
          Expanded(
            child: Obx(() => ListView.builder(
                  controller: controller.scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  itemCount: controller.messages.length,
                  itemBuilder: (context, index) {
                    final message = controller.messages[index];
                    return _buildMessageBubble(message);
                  },
                )),
          ),

          // Typing Indicator
          Obx(() => controller.isTyping.value
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                            bottomLeft: Radius.zero,
                          ),
                        ),
                        child: Row(
                          children: [
                            const Text('Alex is typing', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            _buildDotIndicator(),
                          ],
                        ),
                      ),
                    ],
                  ).animate().fade().slideX(begin: -0.1),
                )
              : const SizedBox.shrink()),

          // Input Area
          _buildInputArea(controller),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(LucideIcons.arrowLeft, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Stack(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.success,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              )
            ],
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Row(
                  children: [
                    Text('Online', style: TextStyle(color: AppColors.success, fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Align(
      alignment: message.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(maxWidth: Get.width * 0.75),
        decoration: BoxDecoration(
          gradient: message.isMe ? AppColors.primaryGradient : null,
          color: message.isMe ? null : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomRight: message.isMe ? Radius.zero : const Radius.circular(20),
            bottomLeft: message.isMe ? const Radius.circular(20) : Radius.zero,
          ),
          border: message.isMe ? null : Border.all(color: Colors.grey[200]!),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: TextStyle(color: message.isMe ? Colors.white : Colors.black, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 4),
            Text(
              DateFormat('hh:mm a').format(message.timestamp),
              style: TextStyle(color: message.isMe ? Colors.white70 : Colors.grey, fontSize: 9, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ).animate().fade().slideY(begin: 0.1),
    );
  }

  Widget _buildInputArea(MockChatController controller) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(14)),
            child: Icon(LucideIcons.image, size: 20, color: Colors.grey),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                controller: controller.messageController,
                decoration: const InputDecoration(
                  hintText: 'Type a message...',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
                style: const TextStyle(fontSize: 14),
                onSubmitted: (_) => controller.sendMessage(),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: controller.sendMessage,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)],
              ),
              child: Icon(LucideIcons.send, size: 18, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDotIndicator() {
    return Row(
      children: List.generate(3, (index) => Container(
        width: 4,
        height: 4,
        margin: const EdgeInsets.only(right: 2),
        decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
      ).animate(onPlay: (c) => c.repeat()).scale(duration: 600.ms, delay: (index * 200).ms, begin: const Offset(0.5, 0.5), end: const Offset(1.5, 1.5), curve: Curves.easeInOut)),
    );
  }
}
