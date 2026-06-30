import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';

class TrackingController extends GetxController {
  var currentStep = 2.obs;

  final List<TrackingStep> steps = [
    TrackingStep(icon: LucideIcons.navigation, label: "On the way", desc: "Alex is heading to your location", done: true),
    TrackingStep(icon: LucideIcons.mapPin, label: "Arrived", desc: "Alex has arrived at your location", done: true),
    TrackingStep(icon: LucideIcons.wrench, label: "Working", desc: "Service in progress", done: false),
    TrackingStep(icon: LucideIcons.checkCircle, label: "Completed", desc: "Job completed successfully", done: false),
  ];

  void goToPayment() {
    Get.toNamed(Routes.PAYMENT);
  }
}

class TrackingStep {
  final IconData icon;
  final String label;
  final String desc;
  final bool done;
  TrackingStep({required this.icon, required this.label, required this.desc, required this.done});
}

class TrackingView extends GetView<TrackingController> {
  const TrackingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(TrackingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back()),
                    const SizedBox(width: 16),
                    const Text('Live Tracking', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 24),

                // Map Placeholder
                _buildMapPlaceholder(),
                const SizedBox(height: 24),

                // Worker Card
                _buildWorkerCard(),
                const SizedBox(height: 24),

                // Status Steps
                _buildStatusSteps(controller),
              ],
            ),
          ),

          // Bottom Action Button
          Positioned(
            bottom: 30,
            left: 24,
            right: 24,
            child: Container(
              height: 64,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: ElevatedButton(
                onPressed: controller.goToPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                child: const Text('Complete & Pay', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ).animate().fade().slideY(begin: 0.5),
          ),
        ],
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
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          // Grid Pattern
          Opacity(
            opacity: 0.1,
            child: CustomPaint(
              size: const Size(double.infinity, 220),
              painter: GridPainter(),
            ),
          ),

          // Pulsating Marker
          Center(
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Icon(LucideIcons.navigation, color: AppColors.primary, size: 16),
                ),
              ),
            ).animate(onPlay: (controller) => controller.repeat())
             .scale(duration: const Duration(seconds: 1), begin: const Offset(0.8, 0.8), end: const Offset(1.2, 1.2), curve: Curves.easeInOut)
             .fade(duration: const Duration(seconds: 1), begin: 0.4, end: 0.8),
          ),

          // Estimated Time
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(LucideIcons.clock, color: Colors.white, size: 16),
                  const SizedBox(width: 12),
                  const Text('Estimated: 15 min remaining', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkerCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text('Master Electrician', style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Row(
            children: [
              _buildActionIcon(LucideIcons.messageSquare, AppColors.primary.withOpacity(0.1), AppColors.primary, () => Get.toNamed(Routes.CHAT)),
              const SizedBox(width: 12),
              _buildActionIcon(LucideIcons.phone, AppColors.primary, Colors.white, () {}),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, Color bgColor, Color iconColor, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }

  Widget _buildStatusSteps(TrackingController controller) {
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
          const Text('Tracking Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 24),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: controller.steps.length,
            itemBuilder: (context, index) {
              final step = controller.steps[index];
              final isLast = index == controller.steps.length - 1;
              final isDone = step.done;
              final isCurrent = index == controller.currentStep.value;

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDone ? AppColors.success : (isCurrent ? AppColors.primary : Colors.grey[200]),
                          gradient: isDone ? null : (isCurrent ? AppColors.primaryGradient : null),
                        ),
                        child: Icon(step.icon, color: isDone || isCurrent ? Colors.white : Colors.grey, size: 16),
                      ),
                      if (!isLast)
                        Container(
                          width: 2,
                          height: 40,
                          color: isDone ? AppColors.success : Colors.grey[200],
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(step.label, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDone || isCurrent ? Colors.black : Colors.grey)),
                        Text(step.desc, style: TextStyle(color: Colors.grey[500], fontSize: 12, fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 30) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 30) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
