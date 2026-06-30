import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/worker_bottom_nav.dart';
import '../../routes/app_routes.dart';

class WorkerProfileController extends GetxController {
  final List<WorkerReview> reviews = [
    WorkerReview(name: "Jessica L.", rating: 5, text: "Incredible work! Fixed my wiring issue in under an hour.", date: "2 days ago"),
    WorkerReview(name: "Tom R.", rating: 5, text: "Very professional and clean. Highly recommend.", date: "1 week ago"),
    WorkerReview(name: "Maria G.", rating: 4, text: "Good service, arrived on time. Will book again.", date: "2 weeks ago"),
  ];

  final List<String> skills = ["Wiring", "Panel Upgrade", "Lighting", "Troubleshooting", "Smart Home", "Safety Inspection"];
}

class WorkerReview {
  final String name;
  final int rating;
  final String text;
  final String date;
  WorkerReview({required this.name, required this.rating, required this.text, required this.date});
}

class WorkerProfileView extends GetView<WorkerProfileController> {
  const WorkerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WorkerProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
                  height: 300,
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back(), isTransparent: true),
                          // Mode Switcher Placeholder
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
                            child: const Text('Switch to Client', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                            ),
                            child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))),
                          ),
                          const SizedBox(width: 20),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Alex Rivera', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                              Text('Master Electrician', style: TextStyle(color: Colors.white70, fontSize: 16)),
                              SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(LucideIcons.star, color: Color(0xFFF9A01B), size: 16),
                                  Text(' 4.9', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                  SizedBox(width: 16),
                                  Icon(LucideIcons.mapPin, color: Colors.white70, size: 16),
                                  Text(' 2.3 km', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w500)),
                                ],
                              )
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 24),
                    // Trust Badge
                    _buildTrustBadge(),
                    const SizedBox(height: 24),

                    // Stats
                    _buildStatsRow(),
                    const SizedBox(height: 32),

                    // Skills
                    const Text('Skills & Expertise', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    _buildSkillsWrap(controller),
                    const SizedBox(height: 32),

                    // Reviews
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('142 reviews', style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ...controller.reviews.map((r) => _buildReviewCard(r)),
                  ]),
                ),
              ),
            ],
          ),

          // Bottom CTA
          Positioned(
            bottom: 100, // Above BottomNav
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                border: Border(top: BorderSide(color: Colors.grey[200]!)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[200]!),
                    ),
                    child: Center(
                      child: IconButton(
                        icon: Icon(LucideIcons.messageSquare, color: AppColors.primary),
                        onPressed: () => Get.toNamed(Routes.CHAT),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 56,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 15)],
                      ),
                      child: ElevatedButton(
                        onPressed: () => Get.toNamed(Routes.BOOKING),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text('Book Now — \$45/hr', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Worker Bottom Nav
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: WorkerBottomNav(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, VoidCallback onTap, {bool isTransparent = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isTransparent ? Colors.white.withOpacity(0.15) : Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildTrustBadge() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15)],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF2BA972), Color(0xFF1B8A5A)]),
              shape: BoxShape.circle,
            ),
            child: Icon(LucideIcons.shield, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('98%', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.green[50], borderRadius: BorderRadius.circular(20)),
                      child: const Text('Verified', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 10)),
                    ),
                  ],
                ),
                Text('Trust Score • Background Checked', style: TextStyle(color: Colors.grey[500], fontSize: 13, fontWeight: FontWeight.w500)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatCard(LucideIcons.award, '8 yrs', 'Experience'),
        const SizedBox(width: 12),
        _buildStatCard(LucideIcons.clock, '< 15 min', 'Response'),
        const SizedBox(width: 12),
        _buildStatCard(LucideIcons.star, '234', 'Jobs Done'),
      ],
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(label, style: TextStyle(color: Colors.grey[400], fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsWrap(WorkerProfileController controller) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: controller.skills.map((s) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(s, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 11)),
      )).toList(),
    );
  }

  Widget _buildReviewCard(WorkerReview r) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(r.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              Text(r.date, style: TextStyle(color: Colors.grey[400], fontSize: 11)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(5, (index) => Icon(LucideIcons.star, color: index < r.rating ? const Color(0xFFF9A01B) : Colors.grey[200], size: 14, fill: index < r.rating ? 1 : 0)),
          ),
          const SizedBox(height: 8),
          Text(r.text, style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4)),
        ],
      ),
    );
  }
}
