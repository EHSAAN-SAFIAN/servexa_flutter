import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/models/user.dart';
import '../../data/repositories/auth_repository.dart';

class ProfileController extends GetxController {
  var user = Rxn<User>();
  var isLoading = true.obs;
  var isEditing = false.obs;

  final AuthRepository _authRepository = AuthRepository();
  final ImagePicker _imagePicker = ImagePicker();

  // Form controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchProfile();
  }

  Future<void> fetchProfile() async {
    isLoading.value = true;
    try {
      user.value = await _authRepository.getProfile();
      nameController.text = user.value?.name ?? '';
      emailController.text = user.value?.email ?? '';
      phoneController.text = user.value?.phone ?? '';
    } catch (e) {
      Get.snackbar('Error', 'Failed to load profile');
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
      await _authRepository.updateProfile({
        'name': nameController.text,
        'email': emailController.text,
        'phone': phoneController.text,
      });
      await fetchProfile();
      isEditing.value = false;
      Get.snackbar('Success', 'Profile updated successfully');
    } catch (e) {
      Get.snackbar('Error', 'Failed to update profile');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 75,
      );

      if (image != null) {
        // TODO: Upload image to server
        Get.snackbar('Info', 'Image upload not implemented yet');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image');
    }
  }

  void toggleEditMode() {
    isEditing.value = !isEditing.value;
    if (!isEditing.value) {
      // Reset to original values
      nameController.text = user.value?.name ?? '';
      emailController.text = user.value?.email ?? '';
      phoneController.text = user.value?.phone ?? '';
    }
  }

  void navigateToSettings() {
    Get.toNamed('/profile-settings');
  }

  Future<void> logout() async {
    await _authRepository.logout();
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.onClose();
  }
}
