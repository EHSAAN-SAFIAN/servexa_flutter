import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';

class MockWorkerProfileSetupController extends GetxController {
  var name = ''.obs;
  var email = ''.obs;
  var phone = ''.obs;
  var age = ''.obs;
  var specialization = ''.obs;
  var bio = ''.obs;
  var serviceArea = ''.obs;
  var selectedSkills = <String>["Wiring", "Panel Upgrade"].obs;
  var isAvailable = true.obs;
  var isLoading = false.obs;

  final List<String> allSkills = ["Wiring", "Panel Upgrade", "Lighting", "Troubleshooting", "Smart Home", "Safety Inspection", "AC Repair", "Plumbing", "Painting"];

  void toggleSkill(String skill) {
    if (selectedSkills.contains(skill)) {
      selectedSkills.remove(skill);
    } else {
      selectedSkills.add(skill);
    }
  }

  Future<void> saveProfile() async {
    if (specialization.value.isEmpty || age.value.isEmpty || phone.value.isEmpty) {
      Get.snackbar('Error', 'Please fill in required fields', snackPosition: SnackPosition.BOTTOM, backgroundColor: Colors.red, colorText: Colors.white);
      return;
    }

    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 2));
    isLoading.value = false;
    
    Get.snackbar('Success', 'Profile setup complete!', snackPosition: SnackPosition.BOTTOM, backgroundColor: AppColors.success, colorText: Colors.white);
    Get.offAllNamed(Routes.WORKER_DASHBOARD);
  }
}

class WorkerProfileSetupView extends GetView<MockWorkerProfileSetupController> {
  const WorkerProfileSetupView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockWorkerProfileSetupController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Worker Onboarding', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Complete your professional profile', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  // Avatar Section
                  _buildAvatarSection(controller),
                  const SizedBox(height: 24),

                  // Availability Card
                  _buildAvailabilityCard(controller),
                  const SizedBox(height: 32),

                  // Professional Info
                  _buildSectionTitle('Professional Details', icon: LucideIcons.briefcase),
                  const SizedBox(height: 16),
                  _buildTextField(
                    hint: 'Specialization (e.g. Master Electrician)',
                    icon: LucideIcons.user,
                    onChanged: (v) => controller.specialization.value = v,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          hint: 'Age',
                          icon: LucideIcons.calendar,
                          keyboardType: TextInputType.number,
                          onChanged: (v) => controller.age.value = v,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: _buildTextField(
                          hint: 'Service Area',
                          icon: LucideIcons.mapPin,
                          onChanged: (v) => controller.serviceArea.value = v,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Contact Info
                  _buildSectionTitle('Contact Information', icon: LucideIcons.phone),
                  const SizedBox(height: 16),
                  _buildTextField(hint: 'Full Name', initialValue: controller.name.value, onChanged: (v) => controller.name.value = v),
                  const SizedBox(height: 12),
                  _buildTextField(hint: 'Email', initialValue: controller.email.value, onChanged: (v) => controller.email.value = v),
                  const SizedBox(height: 12),
                  _buildTextField(hint: 'Phone Number', initialValue: controller.phone.value, onChanged: (v) => controller.phone.value = v),
                  const SizedBox(height: 32),

                  // Bio
                  _buildSectionTitle('About Your Experience', icon: LucideIcons.info),
                  const SizedBox(height: 16),
                  TextField(
                    maxLines: 4,
                    onChanged: (v) => controller.bio.value = v,
                    decoration: InputDecoration(
                      hintText: 'Tell customers about your experience...',
                      fillColor: Colors.white,
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: Colors.grey[200]!)),
                    ),
                    style: const TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 32),

                  // Skills
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Select Your Skills', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Obx(() => Text('${controller.selectedSkills.length} SELECTED', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 10))),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSkillsWrap(controller),
                  const SizedBox(height: 48),

                  // Submit Button
                  Obx(() => SizedBox(
                        width: double.infinity,
                        height: 64,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value ? null : controller.saveProfile,
                          child: Text(controller.isLoading.value ? 'Saving...' : 'Start Receiving Jobs'),
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarSection(MockWorkerProfileSetupController controller) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20)],
      ),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: AppColors.primary.withOpacity(0.2), style: BorderStyle.solid),
                ),
                child: Center(
                  child: Obx(() => Text(
                        controller.name.value.isNotEmpty ? controller.name.value.substring(0, 1).toUpperCase() : 'W',
                        style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900, color: AppColors.primary.withOpacity(0.3)),
                      )),
                ),
              ),
              Positioned(
                bottom: -5,
                right: -5,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Icon(LucideIcons.camera, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Text(controller.name.value.isEmpty ? 'Your Name' : controller.name.value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          Obx(() => Text(controller.specialization.value.isEmpty ? 'Service Provider' : controller.specialization.value.toUpperCase(), style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.5))),
        ],
      ),
    ).animate().fade().scale(begin: const Offset(0.9, 0.9));
  }

  Widget _buildAvailabilityCard(MockWorkerProfileSetupController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Obx(() => Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(shape: BoxShape.circle, color: controller.isAvailable.value ? AppColors.success : Colors.grey),
              )),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() => Text(controller.isAvailable.value ? 'Available for Jobs' : 'Currently Offline', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                const Text('Stay online to receive requests', style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Obx(() => Switch(
                value: controller.isAvailable.value,
                onChanged: (v) => controller.isAvailable.value = v,
                activeColor: AppColors.primary,
              )),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, {required IconData icon}) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildTextField({required String hint, IconData? icon, String? initialValue, TextInputType? keyboardType, required Function(String) onChanged}) {
    return TextField(
      onChanged: onChanged,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon, size: 20) : null,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: Colors.grey[200]!)),
      ),
      style: const TextStyle(fontSize: 14),
    );
  }

  Widget _buildSkillsWrap(MockWorkerProfileSetupController controller) {
    return Obx(() => Wrap(
          spacing: 8,
          runSpacing: 8,
          children: controller.allSkills.map((skill) {
            final isSelected = controller.selectedSkills.contains(skill);
            return GestureDetector(
              onTap: () => controller.toggleSkill(skill),
              child: AnimatedContainer(
                duration: 200.ms,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.grey[100],
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)] : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      skill,
                      style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      Icon(LucideIcons.x, color: Colors.white, size: 12),
                    ]
                  ],
                ),
              ),
            );
          }).toList(),
        ));
  }
}
