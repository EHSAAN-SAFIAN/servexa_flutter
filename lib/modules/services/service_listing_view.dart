import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav.dart';
import '../../data/repositories/services_repository.dart';

class ServiceListingController extends GetxController {
  final ServicesRepository _servicesRepository = ServicesRepository();
  
  var viewMode = 'list'.obs; // list, grid
  var activeFilter = 'All'.obs;
  var searchQuery = ''.obs;
  var isLoading = true.obs;
  
  final RxList<dynamic> workers = <dynamic>[].obs;
  final List<String> filters = ["All", "Top Rated", "Nearest", "Lowest Price"];
  
  int? categoryId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.parameters;
    if (args['category'] != null) {
      categoryId = int.tryParse(args['category']!);
    }
    if (args['search'] != null) {
      searchQuery.value = args['search']!;
    }
    fetchWorkers();
  }

  Future<void> fetchWorkers() async {
    try {
      isLoading.value = true;
      final data = await _servicesRepository.getWorkers(
        categoryId: categoryId,
        query: searchQuery.value.isEmpty ? null : searchQuery.value,
      );
      workers.value = data;
    } catch (e) {
      print('Error fetching workers: $e');
    } finally {
      isLoading.value = false;
    }
  }

  List<dynamic> get processedWorkers {
    var result = List<dynamic>.from(workers);
    
    // Sort based on active filter
    if (activeFilter.value == 'Top Rated') {
      result.sort((a, b) => (b['rating'] as num? ?? 0).compareTo(a['rating'] as num? ?? 0));
    } else if (activeFilter.value == 'Lowest Price') {
      result.sort((a, b) => (a['hourly_rate'] as num? ?? 0).compareTo(b['hourly_rate'] as num? ?? 0));
    } else {
      // Default: sort by rating + trust
      result.sort((a, b) {
        final aScore = (a['rating'] as num? ?? 0) + ((a['trust_score'] as num? ?? 0) / 100);
        final bScore = (b['rating'] as num? ?? 0) + ((b['trust_score'] as num? ?? 0) / 100);
        return bScore.compareTo(aScore);
      });
    }
    
    return result;
  }

  String getInitials(String name) {
    return name.split(' ').map((n) => n[0]).join('').toUpperCase();
  }
}

class WorkerListingItem {
  final String name;
  final String role;
  final double rating;
  final int trust;
  final String price;
  final String avatar;
  final int jobs;
  WorkerListingItem({required this.name, required this.role, required this.rating, required this.trust, required this.price, required this.avatar, required this.jobs});
}

class ServiceListingView extends GetView<ServiceListingController> {
  const ServiceListingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ServiceListingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Row(
                  children: [
                    _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back()),
                    const SizedBox(width: 16),
                    Obx(() => _buildHeaderButton(
                      controller.viewMode.value == 'list' ? LucideIcons.layoutGrid : LucideIcons.list,
                      () => controller.viewMode.value = controller.viewMode.value == 'list' ? 'grid' : 'list',
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.card,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            Icon(LucideIcons.search, color: Colors.grey.shade600, size: 16),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search workers...',
                                  hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                                  border: InputBorder.none,
                                  isDense: true,
                                ),
                                onChanged: (value) {
                                  controller.searchQuery.value = value;
                                  controller.fetchWorkers();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 4))],
                      ),
                      child: Icon(LucideIcons.sliders, color: Colors.white, size: 20),
                    ),
                  ],
                ),
              ),

              // Filters
              SizedBox(
                height: 60,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  itemCount: controller.filters.length,
                  itemBuilder: (context, index) {
                    final filter = controller.filters[index];
                    return Obx(() {
                      final isActive = controller.activeFilter.value == filter;
                      return GestureDetector(
                        onTap: () => controller.activeFilter.value = filter,
                        child: AnimatedContainer(
                          duration: 300.ms,
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            gradient: isActive ? AppColors.primaryGradient : null,
                            color: isActive ? null : AppColors.card,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: isActive ? Colors.transparent : AppColors.border),
                            boxShadow: isActive ? [BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))] : null,
                          ),
                          child: Center(
                            child: Text(
                              filter,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: isActive ? Colors.white : Colors.grey.shade600,
                              ),
                            ),
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),

              // Results
              Expanded(
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return Padding(
                      padding: const EdgeInsets.all(24),
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: controller.viewMode.value == 'grid' ? 2 : 1,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: controller.viewMode.value == 'grid' ? 0.8 : 4,
                        ),
                        itemCount: 4,
                        itemBuilder: (context, index) {
                          return Container(
                            decoration: BoxDecoration(
                              color: AppColors.card,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: AppColors.border),
                            ),
                          ).animate().shimmer();
                        },
                      ),
                    );
                  }
                  
                  final processedWorkers = controller.processedWorkers;
                  
                  if (processedWorkers.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(LucideIcons.search, color: Colors.grey.shade400, size: 32),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No professionals found',
                            style: TextStyle(color: Colors.grey.shade600, fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 100),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: controller.viewMode.value == 'grid' ? 2 : 1,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: controller.viewMode.value == 'grid' ? 0.8 : 4,
                    ),
                    itemCount: processedWorkers.length,
                    itemBuilder: (context, index) {
                      final worker = processedWorkers[index];
                      return GestureDetector(
                        onTap: () => Get.toNamed('/worker/${worker['id']}'),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.card,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.border.withOpacity(0.5)),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
                          ),
                          child: controller.viewMode.value == 'grid'
                              ? _buildGridWorkerCard(worker, controller)
                              : _buildListWorkerCard(worker, controller),
                        ),
                      ).animate().fade(delay: (index * 50).ms).scale(begin: const Offset(0.95, 0.95));
                    },
                  );
                }),
              ),
            ],
          ),
          
          const AppBottomNav(),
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
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Icon(icon, color: AppColors.foreground, size: 20),
      ),
    );
  }

  Widget _buildListWorkerCard(dynamic worker, ServiceListingController controller) {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Center(
            child: Text(
              controller.getInitials(worker['name'] ?? '??'),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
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
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                (worker['category_name'] ?? 'Professional').toUpperCase(),
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Row(
                    children: [
                      Icon(LucideIcons.star, color: Colors.amber, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        (worker['rating'] ?? 4.5).toString(),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Row(
                    children: [
                      Icon(LucideIcons.shield, color: AppColors.success, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        '${worker['trust_score'] ?? 90}%',
                        style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Text(
          '\$${worker['hourly_rate'] ?? 45}/hr',
          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildGridWorkerCard(dynamic worker, ServiceListingController controller) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: Text(
              controller.getInitials(worker['name'] ?? '??'),
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          worker['name'] ?? 'Worker',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          (worker['category_name'] ?? 'Professional').toUpperCase(),
          style: TextStyle(
            color: Colors.grey.shade600,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Icon(LucideIcons.star, color: Colors.amber, size: 12),
                const SizedBox(width: 4),
                Text(
                  (worker['rating'] ?? 4.5).toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Row(
              children: [
                Icon(LucideIcons.shield, color: AppColors.success, size: 12),
                const SizedBox(width: 4),
                Text(
                  '${worker['trust_score'] ?? 90}%',
                  style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          '\$${worker['hourly_rate'] ?? 45}/hr',
          style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ],
    );
  }
}
