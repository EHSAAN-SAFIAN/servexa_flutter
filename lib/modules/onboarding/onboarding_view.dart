import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../login/login_view.dart';

class OnboardingController extends GetxController {
  var currentIndex = 0.obs;
  final pageController = PageController();

  final List<OnboardingSlide> slides = [
    OnboardingSlide(
      icon: LucideIcons.shield,
      title: "Trusted Workers",
      subtitle: "Every provider is verified, background-checked, and rated by real customers.",
      gradient: AppColors.primaryGradient,
    ),
    OnboardingSlide(
      icon: LucideIcons.calendarCheck,
      title: "Easy Booking",
      subtitle: "Book a service in seconds. Choose instant or scheduled — we handle the rest.",
      gradient: const LinearGradient(
        colors: [Color(0xFF2BA972), Color(0xFF1B8A5A)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    OnboardingSlide(
      icon: LucideIcons.creditCard,
      title: "Secure Payments",
      subtitle: "Your money is held safely in escrow until the job is completed to your satisfaction.",
      gradient: AppColors.accentGradient,
    ),
  ];

  void next() {
    if (currentIndex.value < slides.length - 1) {
      pageController.nextPage(duration: 300.ms, curve: Curves.easeInOut);
    } else {
      Get.offNamed('/login');
    }
  }

  void skip() {
    Get.offNamed('/login');
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}

class OnboardingSlide {
  final IconData icon;
  final String title;
  final String subtitle;
  final Gradient gradient;

  OnboardingSlide({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradient,
  });
}

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnboardingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: controller.skip,
                  child: const Text('Skip', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                ),
              ),
            ),

            // Slides
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (index) => controller.currentIndex.value = index,
                itemCount: controller.slides.length,
                itemBuilder: (context, index) {
                  final slide = controller.slides[index];
                  return Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            gradient: slide.gradient,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: (slide.gradient as LinearGradient).colors.first.withOpacity(0.3),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Icon(slide.icon, size: 48, color: Colors.white),
                        ).animate(key: ValueKey(index)).fade().scale(curve: Curves.elasticOut),
                        const SizedBox(height: 48),
                        Text(
                          slide.title,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32),
                        ).animate(key: ValueKey(index)).fade(delay: 200.ms).slideY(begin: 0.2),
                        const SizedBox(height: 16),
                        Text(
                          slide.subtitle,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Colors.grey[600],
                                height: 1.5,
                              ),
                        ).animate(key: ValueKey(index)).fade(delay: 400.ms).slideY(begin: 0.2),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Dot Indicator
                  Row(
                    children: List.generate(
                      controller.slides.length,
                      (index) => Obx(() => AnimatedContainer(
                            duration: 300.ms,
                            margin: const EdgeInsets.only(right: 8),
                            height: 8,
                            width: controller.currentIndex.value == index ? 24 : 8,
                            decoration: BoxDecoration(
                              color: controller.currentIndex.value == index ? AppColors.primary : Colors.grey[300],
                              borderRadius: BorderRadius.circular(4),
                            ),
                          )),
                    ),
                  ),

                  // Next Button
                  Obx(() => Container(
                        height: 56,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ElevatedButton(
                          onPressed: controller.next,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            minimumSize: const Size(0, 56),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(controller.currentIndex.value == controller.slides.length - 1 ? "Get Started" : "Next"),
                              const SizedBox(width: 8),
                              Icon(LucideIcons.arrowRight, size: 18),
                            ],
                          ),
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
}
