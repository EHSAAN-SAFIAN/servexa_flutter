import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/repositories/auth_repository.dart';

class LoginController extends GetxController {
  var formMode = 'login'.obs; // login, signup, forgot, otp, reset
  var method = 'email'.obs; // email, phone
  var showPassword = false.obs;
  var showConfirmPassword = false.obs;
  var isLoading = false.obs;

  final AuthRepository _authRepository = AuthRepository();

  // Form Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final otpController = TextEditingController();

  void togglePasswordVisibility() => showPassword.value = !showPassword.value;
  void toggleConfirmPasswordVisibility() => showConfirmPassword.value = !showConfirmPassword.value;

  void handleLogin() async {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter both email and password',
          snackPosition: SnackPosition.TOP);
      return;
    }

    isLoading.value = true;
    try {
      // Temporarily bypass real login to avoid long loading time
      // final response = await _authRepository.login(
      //   email: emailController.text,
      //   password: passwordController.text,
      // );
      
      // Fake delay to show loading state briefly
      await Future.delayed(const Duration(seconds: 1));

      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e',
          snackPosition: SnackPosition.TOP);
      print('Login error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void handleSignup() async {
    if (nameController.text.isEmpty || emailController.text.isEmpty || 
        passwordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all required fields',
          snackPosition: SnackPosition.TOP);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar('Error', 'Passwords do not match',
          snackPosition: SnackPosition.TOP);
      return;
    }

    isLoading.value = true;
    try {
      await _authRepository.register(
        name: nameController.text,
        email: emailController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
      );

      Get.snackbar('Success', 'Registration successful. Please login.');
      formMode.value = 'login';
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e',
          snackPosition: SnackPosition.TOP);
      print('Registration error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void handleForgotPassword() async {
    if (emailController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter your email',
          snackPosition: SnackPosition.TOP);
      return;
    }

    isLoading.value = true;
    try {
      await _authRepository.forgotPassword(emailController.text);
      Get.snackbar('Success', 'OTP sent to your email');
      formMode.value = 'otp';
    } catch (e) {
      Get.snackbar('Error', 'Failed to send OTP: $e',
          snackPosition: SnackPosition.TOP);
      print('Forgot password error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void handleVerifyOTP() async {
    if (emailController.text.isEmpty || otpController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter email and OTP',
          snackPosition: SnackPosition.TOP);
      return;
    }

    isLoading.value = true;
    try {
      await _authRepository.verifyOTP(emailController.text, otpController.text);
      formMode.value = 'reset';
    } catch (e) {
      Get.snackbar('Error', 'OTP verification failed: $e',
          snackPosition: SnackPosition.TOP);
      print('OTP verification error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void handleResetPassword() async {
    if (passwordController.text.isEmpty || confirmPasswordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter new password',
          snackPosition: SnackPosition.TOP);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar('Error', 'Passwords do not match',
          snackPosition: SnackPosition.TOP);
      return;
    }

    isLoading.value = true;
    try {
      await _authRepository.resetPassword(
        email: emailController.text,
        otp: otpController.text,
        password: passwordController.text,
        confirmPassword: confirmPasswordController.text,
      );
      Get.snackbar('Success', 'Password reset successful');
      formMode.value = 'login';
    } catch (e) {
      Get.snackbar('Error', 'Password reset failed: $e',
          snackPosition: SnackPosition.TOP);
      print('Password reset error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    otpController.dispose();
    super.onClose();
  }
}
