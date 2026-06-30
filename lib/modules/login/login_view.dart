import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import 'login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    final mode = Get.currentRoute == '/signup' ? 'signup' : 'login';
    controller.formMode.value = mode;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 768) {
            return Row(
              children: [
                Expanded(child: _buildHeroSection(context)),
                Expanded(child: _buildFormSection(context, controller)),
              ],
            );
          }
          return Column(
            children: [
              SizedBox(
                height: 256,
                child: _buildHeroSection(context),
              ),
              Expanded(child: _buildFormSection(context, controller)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Stack(
      children: [
        Image.network(
          'https://images.unsplash.com/photo-1621905251189-08b45d6a269e?q=80&w=2069&auto=format&fit=crop',
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        Container(
          color: AppColors.primary.withOpacity(0.2),
        ),
        Positioned(
          top: 24,
          left: 24,
          child: GestureDetector(
            onTap: () => Get.toNamed('/'),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(LucideIcons.shield, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 8),
                Text(
                  'Servexa',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          bottom: 24,
          left: 24,
          right: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Secure your account\nwith confidence.',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'We use industry-leading encryption and verification to keep your data safe.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(LucideIcons.checkCircle, color: Colors.white, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Trusted by over 1M+ users worldwide for secure service bookings.',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFormSection(BuildContext context, LoginController controller) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.all(24),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 24),
            Obx(() => Text(
                  _getTitle(controller.formMode.value),
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.foreground,
                  ),
                )),
            const SizedBox(height: 8),
            Obx(() => Text(
                  _getSubtitle(controller.formMode.value),
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                )),
            
            const SizedBox(height: 32),
            // Method toggle
            Obx(() {
              if (controller.formMode.value == 'login' || controller.formMode.value == 'signup') {
                return Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _buildMethodButton(controller, 'email', LucideIcons.mail, 'Email'),
                      _buildMethodButton(controller, 'phone', LucideIcons.phone, 'Phone'),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
            
            const SizedBox(height: 24),
            // Form Fields
            Obx(() => Column(
                  children: [
                    if (controller.formMode.value == 'signup') ...[
                      _buildTextField(
                        controller: controller.nameController,
                        hint: 'Full name',
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (controller.formMode.value == 'login' ||
                        controller.formMode.value == 'signup' ||
                        controller.formMode.value == 'forgot') ...[
                      controller.method.value == 'email' || controller.formMode.value == 'forgot'
                          ? _buildTextField(
                              controller: controller.emailController,
                              hint: 'Email address',
                              keyboardType: TextInputType.emailAddress,
                            )
                          : _buildTextField(
                              controller: controller.phoneController,
                              hint: 'Phone number',
                              keyboardType: TextInputType.phone,
                            ),
                      const SizedBox(height: 16),
                    ],
                    if (controller.formMode.value == 'otp') ...[
                      _buildTextField(
                        controller: controller.otpController,
                        hint: 'Enter 6-digit OTP',
                        textAlign: TextAlign.center,
                        letterSpacing: 8.0,
                        maxLength: 6,
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (controller.formMode.value == 'login' ||
                        controller.formMode.value == 'signup' ||
                        controller.formMode.value == 'reset') ...[
                      _buildPasswordField(
                        controller: controller.passwordController,
                        hint: controller.formMode.value == 'reset' ? 'New Password' : 'Password',
                        showPassword: controller.showPassword.value,
                        toggleVisibility: controller.togglePasswordVisibility,
                      ),
                      const SizedBox(height: 16),
                    ],
                    if (controller.formMode.value == 'signup' || controller.formMode.value == 'reset') ...[
                      _buildPasswordField(
                        controller: controller.confirmPasswordController,
                        hint: 'Confirm password',
                        showPassword: controller.showConfirmPassword.value,
                        toggleVisibility: controller.toggleConfirmPasswordVisibility,
                      ),
                    ],
                  ],
                )),
            
            Obx(() => controller.formMode.value == 'login'
                ? Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Get.toNamed('/forgot-password'),
                      child: Text('Forgot password?', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    ),
                  )
                : const SizedBox.shrink()),
            
            const SizedBox(height: 24),
            
            // Login Button
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.isLoading.value ? null : _getButtonHandler(controller),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: controller.isLoading.value
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : Text(
                            _getButtonText(controller.formMode.value),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                  ),
                )),
            
            const SizedBox(height: 24),
            // Divider
            Row(
              children: [
                Expanded(child: Divider(color: Colors.grey.shade300)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('or continue with', style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ),
                Expanded(child: Divider(color: Colors.grey.shade300)),
              ],
            ),
            const SizedBox(height: 24),
            // Social Login
            Row(
              children: [
                Expanded(
                  child: _buildSocialButton('Google'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildSocialButton('Apple'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Footer
            Center(
              child: Obx(() => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        controller.formMode.value == 'login' ? "Don't have an account? " : "Already have an account? ",
                        style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                      ),
                      TextButton(
                        onPressed: () {
                          final newMode = controller.formMode.value == 'login' ? 'signup' : 'login';
                          Get.toNamed(newMode == 'signup' ? '/signup' : '/login');
                        },
                        child: Text(
                          controller.formMode.value == 'login' ? 'Sign up' : 'Sign in',
                          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMethodButton(LoginController controller, String method, IconData icon, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.method.value = method,
        child: Obx(() => Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: controller.method.value == method ? Colors.white : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                boxShadow: controller.method.value == method
                    ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))]
                    : [],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 16, color: controller.method.value == method ? AppColors.foreground : Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: controller.method.value == method ? AppColors.foreground : Colors.grey,
                    ),
                  ),
                ],
              ),
            )),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    TextInputType? keyboardType,
    TextAlign textAlign = TextAlign.start,
    double? letterSpacing,
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textAlign: textAlign,
      maxLength: maxLength,
      style: TextStyle(letterSpacing: letterSpacing, fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        counterText: '',
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required String hint,
    required bool showPassword,
    required VoidCallback toggleVisibility,
  }) {
    return TextField(
      controller: controller,
      obscureText: !showPassword,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: AppColors.card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        suffixIcon: IconButton(
          icon: Icon(
            showPassword ? LucideIcons.eyeOff : LucideIcons.eye,
            size: 20,
            color: Colors.grey.shade600,
          ),
          onPressed: toggleVisibility,
        ),
      ),
    );
  }

  Widget _buildSocialButton(String label) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.card,
      ),
      child: Center(
        child: Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.foreground)),
      ),
    );
  }

  String _getTitle(String mode) {
    switch (mode) {
      case 'signup': return 'Create account';
      case 'forgot': return 'Reset Password';
      case 'otp': return 'Verify OTP';
      case 'reset': return 'New Password';
      default: return 'Welcome back';
    }
  }

  String _getSubtitle(String mode) {
    switch (mode) {
      case 'signup': return 'Join thousands of happy customers today';
      case 'forgot': return 'Enter your email to receive a reset code';
      case 'otp': return "We've sent a code to your email";
      case 'reset': return 'Enter your new password below';
      default: return 'Sign in to continue booking services';
    }
  }

  String _getButtonText(String mode) {
    switch (mode) {
      case 'signup': return 'Create Account';
      case 'forgot': return 'Send OTP';
      case 'otp': return 'Verify OTP';
      case 'reset': return 'Reset Password';
      default: return 'Sign In';
    }
  }

  VoidCallback _getButtonHandler(LoginController controller) {
    switch (controller.formMode.value) {
      case 'signup': return controller.handleSignup;
      case 'forgot': return controller.handleForgotPassword;
      case 'otp': return controller.handleVerifyOTP;
      case 'reset': return controller.handleResetPassword;
      default: return controller.handleLogin;
    }
  }
}
