import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';

class ReviewController extends GetxController {
  var rating = 0.obs;
  var comment = ''.obs;
  var isSubmitted = false.obs;

  final List<String> ratingLabels = ["", "Poor", "Fair", "Good", "Great", "Excellent"];

  void submitReview() {
    isSubmitted.value = true;
  }

  void backToHome() {
    Get.offAllNamed(Routes.HOME);
  }
}

class ReviewView extends GetView<ReviewController> {
  const ReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ReviewController());

    return Obx(() {
      if (controller.isSubmitted.value) {
        return _buildSuccessView(context, controller);
      }
      return _buildReviewFormView(context, controller);
    });
  }

  Widget _buildSuccessView(BuildContext context, ReviewController controller) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🎉', style: TextStyle(fontSize: 64)).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
              const SizedBox(height: 24),
              Text('Thank You!', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 28)),
              const SizedBox(height: 8),
              const Text(
                'Your feedback helps our community thrive.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 48),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.backToHome,
                  child: const Text('Back to Home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReviewFormView(BuildContext context, ReviewController controller) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
        child: Column(
          children: [
            // Header
            Row(
              children: [
                _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back()),
                const SizedBox(width: 16),
                const Text('Leave a Review', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 32),

            // Worker Info
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20)],
              ),
              child: Column(
                children: [
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 15)],
                    ),
                    child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 32))),
                  ),
                  const SizedBox(height: 24),
                  const Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24, letterSpacing: -0.5)),
                  const SizedBox(height: 4),
                  const Text('MASTER ELECTRICIAN', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 10, letterSpacing: 1.5)),
                ],
              ),
            ).animate().fade().slideY(begin: 0.1),

            const SizedBox(height: 40),

            // Rating
            const Text('How was the service?', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                final s = index + 1;
                return Obx(() => GestureDetector(
                  onTap: () => controller.rating.value = s,
                  child: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Icon(
                      LucideIcons.star,
                      size: 40,
                      color: s <= controller.rating.value ? const Color(0xFFF9A01B) : Colors.grey[200],
                      fill: s <= controller.rating.value ? 1.0 : 0.0,
                    ).animate(target: s <= controller.rating.value ? 1 : 0).scale(duration: 200.ms, begin: const Offset(1, 1), end: const Offset(1.2, 1.2)),
                  ),
                ));
              }),
            ),
            Obx(() => controller.rating.value > 0
                ? Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(controller.ratingLabels[controller.rating.value], style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                  )
                : const SizedBox.shrink()),

            const SizedBox(height: 40),

            // Comment
            TextField(
              maxLines: 4,
              onChanged: (v) => controller.comment.value = v,
              decoration: InputDecoration(
                hintText: 'Share your experience... (optional)',
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide(color: Colors.grey[200]!)),
              ),
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 40),

            // Submit Button
            Obx(() => SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: controller.rating.value == 0 ? null : controller.submitReview,
                    child: const Text('Submit Review'),
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }
}
