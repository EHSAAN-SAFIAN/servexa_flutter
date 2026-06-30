import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';
import 'home_controller.dart';

class _CategoryDisplay {
  final IconData icon;
  final Color bg;
  final Color fg;
  const _CategoryDisplay(this.icon, this.bg, this.fg);
}

_CategoryDisplay _categoryDisplay(String name) {
  final n = name.toLowerCase();
  if (n.contains('electri')) return _CategoryDisplay(LucideIcons.zap, const Color(0xFFFFF7ED), const Color(0xFFEA580C));
  if (n.contains('plumb')) return _CategoryDisplay(LucideIcons.droplets, const Color(0xFFEFF6FF), const Color(0xFF2563EB));
  if (n.contains('ac') || n.contains('air')) return _CategoryDisplay(LucideIcons.wind, const Color(0xFFECFEFF), const Color(0xFF0891B2));
  if (n.contains('pain')) return _CategoryDisplay(LucideIcons.paintbrush, const Color(0xFFF5F3FF), const Color(0xFF7C3AED));
  if (n.contains('clean')) return _CategoryDisplay(LucideIcons.layoutGrid, const Color(0xFFF7F9FA), Colors.grey.shade600);
  return _CategoryDisplay(LucideIcons.layoutGrid, Colors.grey.shade100, Colors.grey.shade600);
}

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: CustomScrollView(
        slivers: [
          _buildTabs(),
          SliverPadding(
            padding: const EdgeInsets.all(24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildCategoriesSection(),
                const SizedBox(height: 32),
                _buildTopRatedSection(),
                const SizedBox(height: 32),
                _buildRecommendedSection(),
                const SizedBox(height: 48),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFF6236FF), // Purple theme color
      elevation: 0,
      titleSpacing: 16,
      title: Row(
        children: [
          // Logo
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.amber, width: 1.5),
            ),
            child: const Icon(LucideIcons.shield, color: Colors.amber, size: 20),
          ),
          const Spacer(),
          // Client / Provider Toggle
          Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Client', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Container(width: 40, height: 2, color: Colors.white),
                ],
              ),
              const SizedBox(width: 24),
              Text('Provider', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
          const Spacer(),
          // Icons
          Row(
            children: [
              const Icon(LucideIcons.moon, color: Colors.white, size: 22),
              const SizedBox(width: 16),
              const Icon(LucideIcons.bell, color: Colors.white, size: 22),
              const SizedBox(width: 16),
              const Icon(LucideIcons.menu, color: Colors.white, size: 22),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SliverToBoxAdapter(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    const Text('Home', style: TextStyle(color: Color(0xFF6236FF), fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 8),
                    Container(width: 40, height: 2, color: const Color(0xFF6236FF)),
                  ],
                ),
                const SizedBox(width: 32),
                const Text('Services', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 16)),
                const SizedBox(width: 32),
                const Text('Bookings', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 16)),
              ],
            ),
            const Divider(height: 1, color: Colors.black12),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        Row(
          children: [
            const Text('See all', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF6236FF))),
            const Icon(LucideIcons.chevronRight, size: 16, color: Color(0xFF6236FF)),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoriesSection() {
    return Column(
      children: [
        _buildSectionHeader('Categories'),
        const SizedBox(height: 16),
        Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final cats = controller.categories;
          if (cats.isEmpty) {
            return const Text('No categories available.');
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.9,
            ),
            itemCount: cats.length,
            itemBuilder: (context, index) {
              final cat = cats[index];
              final display = _categoryDisplay(cat.name);
              return GestureDetector(
                onTap: () => Get.toNamed(Routes.SERVICES, arguments: {'category': cat.id}),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                    border: Border.all(color: Colors.black.withOpacity(0.02)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: display.bg,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(display.icon, color: display.fg, size: 24),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          cat.name,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fade(delay: (index * 50).ms).scale();
            },
          );
        }),
      ],
    );
  }

  Widget _buildTopRatedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Top Rated Workers'),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            if (controller.topWorkers.isEmpty) {
              return const Text('No top-rated workers.');
            }

            return ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.topWorkers.length,
              clipBehavior: Clip.none,
              itemBuilder: (context, index) {
                final worker = controller.topWorkers[index];
                return GestureDetector(
                  onTap: () => Get.toNamed('${Routes.CLIENT_WORKER_PROFILE}/${worker.id}'),
                  child: Container(
                    width: 240,
                    margin: const EdgeInsets.only(right: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
                      ],
                      border: Border.all(color: Colors.black.withOpacity(0.02)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color(0xFF8B5CF6), // Purple
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              _getInitials(worker.name),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                worker.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.black87),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                worker.categoryName ?? 'Professional',
                                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 4,
                                children: [
                                  const Icon(LucideIcons.star, color: Colors.amber, size: 14),
                                  Text(
                                    worker.rating,
                                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12, color: Colors.black87),
                                  ),
                                  const SizedBox(width: 4),
                                  Icon(LucideIcons.shield, color: AppColors.success, size: 14),
                                  Text(
                                    '${worker.trustScore}%',
                                    style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w700, fontSize: 12),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '\$${worker.hourlyRate}/hr',
                                    style: const TextStyle(color: Color(0xFF6236FF), fontWeight: FontWeight.w700, fontSize: 12),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ).animate().fade(delay: (index * 50).ms).slideX(begin: 0.1),
                );
              },
            );
          }),
        ),
      ],
    );
  }

  Widget _buildRecommendedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recommended for You', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 16),
        Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.recommendedWorkers.isEmpty) {
            return const Text('No recommendations available.');
          }

          return Column(
            children: controller.recommendedWorkers.map((worker) {
              return GestureDetector(
                onTap: () => Get.toNamed('${Routes.CLIENT_WORKER_PROFILE}/${worker.id}'),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4))
                    ],
                    border: Border.all(color: Colors.black.withOpacity(0.02)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981), // Green
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            _getInitials(worker.name),
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              worker.name,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.black87),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              worker.categoryName ?? 'Professional',
                              style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(LucideIcons.star, color: Colors.amber, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  worker.rating,
                                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: Colors.black87),
                                ),
                                const SizedBox(width: 16),
                                Icon(LucideIcons.shield, color: AppColors.success, size: 14),
                                const SizedBox(width: 4),
                                Text(
                                  '${worker.trustScore}%',
                                  style: TextStyle(color: AppColors.success, fontWeight: FontWeight.w700, fontSize: 13),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '\$${worker.hourlyRate}/hr',
                        style: const TextStyle(color: Color(0xFF6236FF), fontWeight: FontWeight.w700, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }

  String _getInitials(String name) {
    if (name.trim().isEmpty) return '??';
    final parts = name.trim().split(' ');
    if (parts.length == 1) {
      return parts[0].isNotEmpty ? parts[0][0].toUpperCase() : '?';
    }
    return parts.take(2).map((n) => n.isNotEmpty ? n[0].toUpperCase() : '').join();
  }
}
