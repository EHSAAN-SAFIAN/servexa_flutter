import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/repositories/worker_repository.dart';

class WorkerProfileSetupController extends GetxController {
  var currentStep = 0.obs;
  var isLoading = false.obs;
  var profileData = <String, dynamic>{}.obs;
  var avatarUrl = ''.obs;

  final WorkerRepository _workerRepository = WorkerRepository();
  final ImagePicker _imagePicker = ImagePicker();

  // Form controllers
  final nameController = TextEditingController();
  final bioController = TextEditingController();
  final hourlyRateController = TextEditingController();
  final categoryController = TextEditingController();
  final experienceController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final zipCodeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadDraft();
  }

  Future<void> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final draft = prefs.getString('provider_onboarding_draft');
    if (draft != null) {
      try {
        profileData.value = Map<String, dynamic>.from(
          jsonDecode(draft) ?? {}
        );
        _populateForm();
      } catch (e) {
        // If legacy format causes decoding error, start fresh
        profileData.value = {};
      }
    }
  }

  void _populateForm() {
    nameController.text = profileData['name'] ?? '';
    bioController.text = profileData['bio'] ?? '';
    hourlyRateController.text = profileData['hourly_rate']?.toString() ?? '';
    categoryController.text = profileData['category'] ?? '';
    experienceController.text = profileData['experience']?.toString() ?? '';
    phoneController.text = profileData['phone'] ?? '';
    addressController.text = profileData['address'] ?? '';
    cityController.text = profileData['city'] ?? '';
    zipCodeController.text = profileData['zip_code'] ?? '';
    avatarUrl.value = profileData['avatar'] ?? '';
  }

  Future<void> saveDraft() async {
    profileData['name'] = nameController.text;
    profileData['bio'] = bioController.text;
    profileData['hourly_rate'] = hourlyRateController.text;
    profileData['category'] = categoryController.text;
    profileData['experience'] = experienceController.text;
    profileData['phone'] = phoneController.text;
    profileData['address'] = addressController.text;
    profileData['city'] = cityController.text;
    profileData['zip_code'] = zipCodeController.text;
    profileData['avatar'] = avatarUrl.value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('provider_onboarding_draft', jsonEncode(profileData));
  }

  Future<void> pickAvatar() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 75,
      );

      if (image != null) {
        isLoading.value = true;
        try {
          final result = await _workerRepository.uploadAvatar(File(image.path));
          avatarUrl.value = result['avatar'] ?? '';
          await saveDraft();
          Get.snackbar('Success', 'Avatar uploaded successfully');
        } catch (e) {
          Get.snackbar('Error', 'Failed to upload avatar');
        } finally {
          isLoading.value = false;
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image');
    }
  }

  void nextStep() {
    if (currentStep.value < 4) {
      saveDraft();
      currentStep.value++;
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  Future<void> submitProfile() async {
    if (!_validateCurrentStep()) {
      return;
    }

    isLoading.value = true;
    try {
      await saveDraft();
      await _workerRepository.completeOnboardingProfile();
      Get.snackbar('Success', 'Profile setup completed');
      Get.offAllNamed('/worker-dashboard');
    } catch (e) {
      Get.snackbar('Error', 'Failed to complete profile setup');
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateCurrentStep() {
    switch (currentStep.value) {
      case 0:
        if (nameController.text.isEmpty) {
          Get.snackbar('Error', 'Name is required');
          return false;
        }
        break;
      case 1:
        if (categoryController.text.isEmpty) {
          Get.snackbar('Error', 'Category is required');
          return false;
        }
        if (hourlyRateController.text.isEmpty) {
          Get.snackbar('Error', 'Hourly rate is required');
          return false;
        }
        break;
      case 2:
        if (phoneController.text.isEmpty) {
          Get.snackbar('Error', 'Phone number is required');
          return false;
        }
        break;
      case 3:
        if (addressController.text.isEmpty) {
          Get.snackbar('Error', 'Address is required');
          return false;
        }
        if (cityController.text.isEmpty) {
          Get.snackbar('Error', 'City is required');
          return false;
        }
        break;
    }
    return true;
  }

  @override
  void onClose() {
    nameController.dispose();
    bioController.dispose();
    hourlyRateController.dispose();
    categoryController.dispose();
    experienceController.dispose();
    phoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    zipCodeController.dispose();
    super.onClose();
  }
}
