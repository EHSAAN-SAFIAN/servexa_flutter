import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/worker_bottom_nav.dart';

class MockWorkerOrdersController extends GetxController {
  var activeTab = 'pending'.obs; // pending, active, completed

  final Map<String, List<dynamic>> orders = {
    'pending': [
      {'id': 1, 'service': "AC Repair", 'customer': "David Kim", 'address': "123 Oak St, Apt 4B", 'distance': "1.2 km", 'budget': "\$80-120", 'time': "Today, 3:00 PM", 'urgency': "Urgent"},
      {'id': 2, 'service': "Wiring Fix", 'customer': "Sarah Mitchell", 'address': "456 Pine Ave", 'distance': "3.5 km", 'budget': "\$60-90", 'time': "Tomorrow, 10:00 AM", 'urgency': "Normal"},
      {'id': 3, 'service': "Light Installation", 'customer': "James White", 'address': "789 Elm Blvd", 'distance': "5.0 km", 'budget': "\$50-70", 'time': "Tomorrow, 2:00 PM", 'urgency': "Normal"},
    ],
    'active': [
      {'id': 4, 'service': "Panel Upgrade", 'customer': "Lisa Chen", 'address': "321 Maple Dr", 'distance': "0.8 km", 'budget': "\$350", 'time': "In Progress", 'status': "Working"},
      {'id': 5, 'service': "Smart Home Setup", 'customer': "Robert Taylor", 'address': "654 Cedar Ln", 'distance': "2.1 km", 'budget': "\$200", 'time': "On the way", 'status': "On the way"},
    ],
    'completed': [
      {'id': 6, 'service': "Electrical Wiring", 'customer': "Jessica Lopez", 'amount': "\$120", 'rating': 5, 'date': "Today"},
      {'id': 7, 'service': "Safety Inspection", 'customer': "Tom Richards", 'amount': "\$85", 'rating': 5, 'date': "Yesterday"},
      {'id': 8, 'service': "Troubleshooting", 'customer': "Maria Garcia", 'amount': "\$65", 'rating': 4, 'date': "2 days ago"},
    ],
  };
}

class WorkerOrdersView extends GetView<MockWorkerOrdersController> {
  const WorkerOrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockWorkerOrdersController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('My Orders', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                            Text('Manage your service requests', style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500)),
                          ],
                        ),
                        // Mode Switcher Placeholder
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                          child: Icon(LucideIcons.logOut, color: Colors.white, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    // Tabs
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        children: [
                          _buildTabItem('pending', 'Pending', controller),
                          _buildTabItem('active', 'Active', controller),
                          _buildTabItem('completed', 'Done', controller),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Sub-list
              Expanded(
                child: Obx(() {
                  final list = controller.orders[controller.activeTab.value] ?? [];
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final item = list[index];
                      if (controller.activeTab.value == 'pending') {
                        return _buildPendingCard(item);
                      } else if (controller.activeTab.value == 'active') {
                        return _buildActiveCard(item);
                      } else {
                        return _buildCompletedCard(item);
                      }
                    },
                  );
                }),
              ),
            ],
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

  Widget _buildTabItem(String key, String label, MockWorkerOrdersController controller) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.activeTab.value = key,
        child: Obx(() {
          final isActive = controller.activeTab.value == key;
          final count = (controller.orders[key] as List).length;
          return AnimatedContainer(
            duration: 300.ms,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: isActive ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: Text(
                '$label ($count)',
                style: TextStyle(
                  color: isActive ? AppColors.primary : Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPendingCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(item['service'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        if (item['urgency'] == 'Urgent') ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(10)),
                            child: const Text('Urgent', style: TextStyle(color: Colors.red, fontSize: 8, fontWeight: FontWeight.bold)),
                          ),
                        ]
                      ],
                    ),
                    Text(item['customer'], style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                  ],
                ),
              ),
              Text(item['budget'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildIconLabel(LucideIcons.mapPin, item['distance']),
              const SizedBox(width: 16),
              _buildIconLabel(LucideIcons.clock, item['time']),
            ],
          ),
          const SizedBox(height: 8),
          Text(item['address'], style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildBtn('Decline', Colors.white, Colors.grey[600]!, () {}),
              const SizedBox(width: 12),
              _buildBtn('Accept', AppColors.primary, Colors.white, () {}, isGradient: true),
            ],
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildActiveCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['service'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(item['customer'], style: TextStyle(color: Colors.grey[500], fontSize: 13)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(AppColors.primary))),
                    const SizedBox(width: 8),
                    Text(item['status'], style: const TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildIconLabel(LucideIcons.mapPin, item['distance']),
              const SizedBox(width: 16),
              _buildIconLabel(LucideIcons.dollarSign, item['budget']),
            ],
          ),
          const SizedBox(height: 8),
          Text(item['address'], style: TextStyle(color: Colors.grey[400], fontSize: 12)),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2BA972), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              child: const Text('Mark as Completed', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildCompletedCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(14)),
            child: Icon(LucideIcons.checkCircle, color: AppColors.success, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['service'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('${item['customer']} • ${item['date']}', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(item['amount'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              Row(
                children: List.generate(5, (index) => Icon(LucideIcons.star, color: index < item['rating'] ? const Color(0xFFF9A01B) : Colors.grey[200], size: 10, fill: index < item['rating'] ? 1 : 0)),
              ),
            ],
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildIconLabel(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 12, color: Colors.grey[400]),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: Colors.grey[500], fontSize: 11, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildBtn(String label, Color bgColor, Color textColor, VoidCallback onTap, {bool isGradient = false}) {
    return Expanded(
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          gradient: isGradient ? AppColors.primaryGradient : null,
          color: isGradient ? null : bgColor,
          borderRadius: BorderRadius.circular(14),
          border: isGradient ? null : Border.all(color: Colors.grey[200]!),
        ),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 13)),
        ),
      ),
    );
  }
}
