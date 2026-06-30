import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/worker_repository.dart';

class WorkerSettingsController extends GetxController {
  var isLoading = false.obs;
  var isAvailable = false.obs;
  var profileData = <String, dynamic>{}.obs;

  final AuthRepository _authRepository = AuthRepository();
  final WorkerRepository _workerRepository = WorkerRepository();

  // Form controllers
  final currentPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    try {
      final profile = await _workerRepository.getProfile();
      profileData.value = profile;
      isAvailable.value = profile['is_online'] ?? false;
      nameController.text = profile['name'] ?? '';
      emailController.text = profile['email'] ?? '';
      phoneController.text = profile['phone'] ?? '';
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile');
    }
  }

  Future<void> toggleAvailability() async {
    try {
      await _workerRepository.toggleAvailability(!isAvailable.value);
      isAvailable.value = !isAvailable.value;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update availability');
    }
  }

  Future<void> changePassword() async {
    if (currentPasswordController.text.isEmpty || 
        newPasswordController.text.isEmpty || 
        confirmPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all password fields');
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      Get.snackbar('Error', 'New passwords do not match');
      return;
    }

    isLoading.value = true;
    try {
      await _authRepository.changePassword({
        'old_password': currentPasswordController.text,
        'new_password': newPasswordController.text,
        'confirm_password': confirmPasswordController.text,
      });
      Get.snackbar('Success', 'Password changed successfully');
      currentPasswordController.clear();
      newPasswordController.clear();
      confirmPasswordController.clear();
    } catch (e) {
      Get.snackbar('Error', 'Failed to change password');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    if (nameController.text.isEmpty) {
      Get.snackbar('Error', 'Name is required');
      return;
    }

    isLoading.value = true;
    try {
      await _workerRepository.updateProfile({
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
      });
      await fetchProfile();
      Get.snackbar('Success', 'Profile updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deleteAccount() async {
    final confirmed = await Get.dialog(
      AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      isLoading.value = true;
      try {
        // TODO: Implement delete account API
        Get.snackbar('Info', 'Account deletion not implemented yet');
      } catch (e) {
        Get.snackbar('Error', 'Failed to delete account');
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
  }

  void navigateToHelp() {
    Get.snackbar('Info', 'Help center coming soon');
  }

  void navigateToTerms() {
    Get.snackbar('Info', 'Terms of service coming soon');
  }

  void navigateToPrivacy() {
    Get.snackbar('Info', 'Privacy policy coming soon');
  }

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
