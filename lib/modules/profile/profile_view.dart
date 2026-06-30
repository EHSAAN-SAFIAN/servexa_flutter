import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/worker_bottom_nav.dart';
import '../../routes/app_routes.dart';

class MockProfileController extends GetxController {
  var mode = 'client'.obs; // client, worker

  final List<ProfileMenuItem> menuItems = [
    ProfileMenuItem(icon: LucideIcons.user, label: "Edit Profile", path: Routes.PROFILE),
    ProfileMenuItem(icon: LucideIcons.bell, label: "Notifications", path: Routes.PROFILE),
    ProfileMenuItem(icon: LucideIcons.shield, label: "Privacy & Security", path: Routes.PROFILE),
    ProfileMenuItem(icon: LucideIcons.helpCircle, label: "Help Support", path: Routes.PROFILE),
  ];

  void switchMode() {
    if (mode.value == 'client') {
      mode.value = 'worker';
      Get.offAllNamed(Routes.WORKER_DASHBOARD);
    } else {
      mode.value = 'client';
      Get.offAllNamed(Routes.HOME);
    }
  }

  void logout() {
    Get.offAllNamed(Routes.LOGIN);
  }
}

class ProfileMenuItem {
  final IconData icon;
  final String label;
  final String path;
  ProfileMenuItem({required this.icon, required this.label, required this.path});
}

class ProfileView extends GetView<MockProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(24, 80, 24, 40),
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(60)),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(35),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                            ),
                            child: Center(
                              child: Obx(() => Text(
                                    controller.mode.value == 'worker' ? 'AR' : 'JD',
                                    style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
                                  )),
                            ),
                          ),
                          Positioned(
                            bottom: -5,
                            right: -5,
                            child: GestureDetector(
                              onTap: controller.logout,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFDC2626),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: AppColors.primary, width: 2),
                                ),
                                child: Icon(LucideIcons.logOut, color: Colors.white, size: 18),
                              ),
                            ),
                          ),
                        ],
                      ).animate().scale(curve: Curves.elasticOut, duration: 800.ms),
                      const SizedBox(height: 20),
                      Obx(() => Text(
                            controller.mode.value == 'worker' ? 'Alex Rivera' : 'John Doe',
                            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: -0.5),
                          )),
                      Obx(() => Text(
                            controller.mode.value == 'worker' ? 'MASTER ELECTRICIAN' : 'CUSTOMER',
                            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                          )),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                  child: Column(
                    children: [
                      // Mode Switch Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    borderRadius: BorderRadius.circular(16),
                                    boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 10)],
                                  ),
                                  child: Icon(LucideIcons.briefcase, color: Colors.white, size: 24),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Switch Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                    Obx(() => Text('Currently in ${controller.mode.value} mode', style: TextStyle(color: Colors.grey[500], fontSize: 12))),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: controller.switchMode,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey[100],
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                ),
                                child: Obx(() => Text(
                                      'Be a ${controller.mode.value == 'client' ? 'Worker' : 'Client'}',
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    )),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fade().slideY(begin: 0.1),

                      const SizedBox(height: 24),

                      // Menu Items
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
                        ),
                        child: Column(
                          children: List.generate(controller.menuItems.length, (index) {
                            final item = controller.menuItems[index];
                            final isLast = index == controller.menuItems.length - 1;
                            return Column(
                              children: [
                                ListTile(
                                  onTap: () {},
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                  leading: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
                                    child: Icon(item.icon, color: Colors.grey[600], size: 20),
                                  ),
                                  title: Text(item.label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                                  trailing: Icon(LucideIcons.chevronRight, size: 16, color: Colors.grey[400]),
                                ),
                                if (!isLast) Divider(color: Colors.grey[100], height: 1, indent: 24, endIndent: 24),
                              ],
                            );
                          }),
                        ),
                      ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Nav
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Obx(() => controller.mode.value == 'worker' ? const WorkerBottomNav() : const AppBottomNav()),
          ),
        ],
      ),
    );
  }
}
