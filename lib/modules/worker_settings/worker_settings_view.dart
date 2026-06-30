import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/worker_bottom_nav.dart';
import '../../routes/app_routes.dart';

class MockWorkerSettingsController extends GetxController {
  void logout() {
    Get.offAllNamed(Routes.LOGIN);
  }

  void editProfile() {
    Get.toNamed(Routes.WORKER_PROFILE_SETUP);
  }
}

class WorkerSettingsView extends GetView<MockWorkerSettingsController> {
  const WorkerSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockWorkerSettingsController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Worker Settings', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
                            Text('Preferences', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Row(
                          children: [
                            // Mode Switcher Placeholder
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                              child: const Text('To Client', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 12),
                            GestureDetector(
                              onTap: controller.logout,
                              child: Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(color: Colors.red.withOpacity(0.2), borderRadius: BorderRadius.circular(14)),
                                child: Icon(LucideIcons.logOut, color: Colors.red, size: 20),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 100),
                  children: [
                    // Account Section
                    _buildSettingsCard(
                      title: 'Account',
                      desc: 'Update your profile details, services offered, and your availability for new jobs.',
                      icon: LucideIcons.user,
                      onAction: controller.editProfile,
                      actionLabel: 'Edit Profile',
                    ).animate().fade().slideY(begin: 0.1),
                    const SizedBox(height: 24),

                    // Trust & Verification
                    _buildStatusCard(
                      title: 'Trust & Verification',
                      desc: 'Your trust score improves as you complete jobs and maintain high ratings.',
                      icon: LucideIcons.shieldCheck,
                      iconColor: AppColors.success,
                    ).animate().fade(delay: 100.ms).slideY(begin: 0.1),
                  ],
                ),
              ),
            ],
          ),

          // Worker Bottom Nav
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: WorkerBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsCard({
    required String title,
    required String desc,
    required IconData icon,
    required VoidCallback onAction,
    required String actionLabel,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: AppColors.primary, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(desc, style: TextStyle(color: Colors.grey[500], fontSize: 13, height: 1.5)),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: onAction,
              child: Text(actionLabel),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required String title,
    required String desc,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: iconColor.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(desc, style: TextStyle(color: Colors.grey[500], fontSize: 13, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
