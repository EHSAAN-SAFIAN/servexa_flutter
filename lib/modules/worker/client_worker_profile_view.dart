import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav.dart';
import '../../data/repositories/services_repository.dart';
import '../../data/repositories/review_repository.dart';
import '../../data/models/worker.dart' as models;

class ClientWorkerProfileController extends GetxController {
  final ServicesRepository _servicesRepository = ServicesRepository();
  final ReviewRepository _reviewRepository = ReviewRepository();
  
  final RxMap<String, dynamic> worker = <String, dynamic>{}.obs;
  final RxList<dynamic> reviews = <dynamic>[].obs;
  final RxBool isLoading = true.obs;
  
  int? workerId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.parameters;
    if (args['id'] != null) {
      workerId = int.tryParse(args['id']!);
      fetchWorkerData();
    }
  }

  Future<void> fetchWorkerData() async {
    if (workerId == null) return;
    try {
      isLoading.value = true;
      final workerData = await _servicesRepository.getWorkerDetail(workerId!);
      worker.value = workerData.toJson();
      
      try {
        final reviewsData = await _reviewRepository.getWorkerReviews(workerId!);
        reviews.value = reviewsData;
      } catch (e) {
        print('Error fetching reviews: $e');
      }
    } catch (e) {
      print('Error fetching worker: $e');
    } finally {
      isLoading.value = false;
    }
  }

  List<String> get skillList {
    final skills = worker['skills'] as String? ?? '';
    return skills.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }

  String getInitials(String name) {
    return name.split(' ').map((n) => n[0]).join('').toUpperCase();
  }

  String get categoryLabel {
    final subcategory = worker['service_subcategory'] as String?;
    final category = worker['category_name'] as String?;
    if (subcategory != null && subcategory.isNotEmpty) {
      return '$category • $subcategory';
    }
    return category ?? 'Professional';
  }

  String get location {
    final city = worker['city'] as String?;
    final country = worker['country'] as String?;
    final parts = [city, country].where((s) => s != null && s.isNotEmpty).toList();
    return parts.join(', ');
  }
}

class ClientWorkerProfileView extends GetView<ClientWorkerProfileController> {
  const ClientWorkerProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ClientWorkerProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.worker.isEmpty) {
              return const Center(child: Text('Worker not found'));
            }

            final worker = controller.worker;

            return CustomScrollView(
              slivers: [
                // Header
                SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    decoration: BoxDecoration(
                      gradient: AppColors.primaryGradient,
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back()),
                            const SizedBox(width: 16),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  controller.getInitials(worker['name'] ?? '??'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    worker['name'] ?? 'Worker',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    controller.categoryLabel,
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Row(
                                        children: [
                                          Icon(LucideIcons.star, color: Colors.amber, size: 16),
                                          const SizedBox(width: 4),
                                          Text(
                                            (worker['rating'] ?? 4.5).toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (controller.location.isNotEmpty) ...[
                                        const SizedBox(width: 12),
                                        Row(
                                          children: [
                                            Icon(LucideIcons.mapPin, color: Colors.white70, size: 14),
                                            const SizedBox(width: 4),
                                            Text(
                                              controller.location,
                                              style: TextStyle(
                                                color: Colors.white.withOpacity(0.8),
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                      const SizedBox(width: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: (worker['is_online'] == true)
                                              ? Colors.green.withOpacity(0.25)
                                              : Colors.white.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 6,
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: (worker['is_online'] == true)
                                                    ? Colors.green.shade400
                                                    : Colors.white.withOpacity(0.4),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              (worker['is_online'] == true) ? 'Online' : 'Offline',
                                              style: TextStyle(
                                                color: (worker['is_online'] == true)
                                                    ? Colors.green.shade200
                                                    : Colors.white.withOpacity(0.7),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Content
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 120),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Offline Warning
                      if (worker['is_online'] != true)
                        Container(
                          margin: const EdgeInsets.only(bottom: 24),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.red.withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              Icon(LucideIcons.clock, color: Colors.red, size: 20),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Worker is currently offline',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'You can still book them or send a message, but their response might be delayed.',
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ).animate().fade().slideY(),

                      // Trust Badge
                      Container(
                        margin: const EdgeInsets.only(bottom: 24),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.green.shade600, Colors.green.shade700],
                                ),
                                borderRadius: BorderRadius.circular(14),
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
                                      Text(
                                        '${worker['trust_score'] ?? 90}%',
                                        style: const TextStyle(
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.green.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Text(
                                          'Verified',
                                          style: TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 10,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Trust Score • Background Checked',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ).animate().fade().slideY(delay: 50.ms),

                      // Stats
                      Row(
                        children: [
                          _buildStatCard(
                            LucideIcons.award,
                            worker['experience_years'] != null
                                ? '${worker['experience_years']} yrs'
                                : '—',
                            'Experience',
                          ),
                          const SizedBox(width: 12),
                          _buildStatCard(
                            LucideIcons.clock,
                            worker['languages_spoken'] ?? '—',
                            'Languages',
                          ),
                          const SizedBox(width: 12),
                          _buildStatCard(
                            LucideIcons.star,
                            '${worker['jobs_completed'] ?? 0}',
                            'Jobs Done',
                          ),
                        ],
                      ).animate().fade().slideY(delay: 100.ms),

                      const SizedBox(height: 24),

                      // About
                      if (worker['bio'] != null && worker['bio'].toString().isNotEmpty) ...[
                        Text(
                          'About',
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
                          ),
                          child: Text(
                            worker['bio'].toString(),
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                              height: 1.5,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],

                      // Skills
                      Text(
                        'Skills & Expertise',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: (controller.skillList.isNotEmpty ? controller.skillList : ['General Services'])
                            .map((skill) => Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.primary.withOpacity(0.05),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    skill,
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                ))
                            .toList(),
                      ),
                      const SizedBox(height: 24),

                      // Reviews
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Reviews', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(
                            '${controller.reviews.length} reviews',
                            style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ...controller.reviews.map((r) => _buildReviewCard(r)).toList(),
                    ]),
                  ),
                ),
              ],
            );
          }),

          // Bottom CTA
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.background.withOpacity(0.8),
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: IconButton(
                        icon: Icon(LucideIcons.messageCircle, color: AppColors.primary, size: 20),
                        onPressed: () => Get.toNamed('/chat?worker=${controller.workerId}'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => Get.toNamed('/booking?worker=${controller.workerId}'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          child: Text(
                            'Book Now — \$${controller.worker['hourly_rate'] ?? 45}/hr',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(
              label,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard(dynamic review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                review['user_name'] ?? review['name'] ?? 'User',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
              Text(
                review['created_at'] != null
                    ? DateTime.parse(review['created_at']).toString().split(' ')[0]
                    : (review['date'] ?? ''),
                style: TextStyle(color: Colors.grey.shade400, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: List.generate(
              (review['rating'] as num? ?? 5).toInt(),
              (index) => Icon(LucideIcons.star, color: Colors.amber, size: 14),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            review['comment'] ?? review['text'] ?? '',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13, height: 1.4),
          ),
        ],
      ),
    );
  }
}
