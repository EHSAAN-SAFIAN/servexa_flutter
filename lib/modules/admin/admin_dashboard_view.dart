import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';

class AdminDashboardController extends GetxController {
  var activeTab = 'overview'.obs; // overview, users, workers, bookings

  final List<AdminStat> overviewStats = [
    AdminStat(icon: LucideIcons.users, label: "Total Users", value: "12,450", change: "+340 this month", color: AppColors.primary),
    AdminStat(icon: LucideIcons.briefcase, label: "Total Bookings", value: "8,230", change: "+520 this month", color: AppColors.accent),
    AdminStat(icon: LucideIcons.dollarSign, label: "Revenue", value: "\$284,000", change: "+18% vs last month", color: AppColors.success),
    AdminStat(icon: LucideIcons.shield, label: "Verified Workers", value: "1,245", change: "94% verification rate", color: AppColors.primary),
  ];

  final List<AdminAlert> alerts = [
    AdminAlert(type: "warning", message: "3 workers pending verification", time: "1h ago"),
    AdminAlert(type: "info", message: "Monthly revenue target 85% achieved", time: "3h ago"),
  ];

  final List<Map<String, String>> users = [
    {"name": "Emily Johnson", "email": "emily@email.com", "joined": "Today", "status": "Active"},
    {"name": "Michael Brown", "email": "michael@email.com", "joined": "Yesterday", "status": "Active"},
    {"name": "Anna Williams", "email": "anna@email.com", "joined": "2 days ago", "status": "Pending"},
    {"name": "Chris Davis", "email": "chris@email.com", "joined": "3 days ago", "status": "Active"},
  ];

  final List<Map<String, dynamic>> workers = [
    {"name": "Alex Rivera", "service": "Electrician", "rating": 4.9, "trust": "98%", "status": "Verified", "jobs": 234},
    {"name": "Sam Patel", "service": "Plumber", "rating": 4.8, "trust": "96%", "status": "Verified", "jobs": 189},
    {"name": "Jordan Lee", "service": "AC Repair", "rating": 4.7, "trust": "94%", "status": "Pending", "jobs": 56},
    {"name": "Casey Wang", "service": "Painter", "rating": 4.6, "trust": "92%", "status": "Verified", "jobs": 120},
  ];

  final List<Map<String, String>> bookings = [
    {"id": "#B1234", "service": "Electrical Wiring", "customer": "Jessica L.", "worker": "Alex R.", "amount": "\$120", "status": "Completed"},
    {"id": "#B1233", "service": "AC Repair", "customer": "David K.", "worker": "Jordan L.", "amount": "\$95", "status": "In Progress"},
    {"id": "#B1232", "service": "Plumbing Fix", "customer": "Sarah M.", "worker": "Sam P.", "amount": "\$75", "status": "Pending"},
    {"id": "#B1231", "service": "Painting", "customer": "Tom R.", "worker": "Casey W.", "amount": "\$200", "status": "Completed"},
  ];
}

class AdminStat {
  final IconData icon;
  final String label;
  final String value;
  final String change;
  final Color color;
  AdminStat({required this.icon, required this.label, required this.value, required this.change, required this.color});
}

class AdminAlert {
  final String type;
  final String message;
  final String time;
  AdminAlert({required this.type, required this.message, required this.time});
}

class AdminDashboardView extends GetView<AdminDashboardController> {
  const AdminDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AdminDashboardController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                        child: Icon(LucideIcons.arrowLeft, color: Colors.white, size: 20),
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Admin Panel', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Servexa Management', style: TextStyle(color: Colors.white70, fontSize: 11)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Tabs
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
                  child: Row(
                    children: [
                      _buildTab('overview', 'Overview', controller),
                      _buildTab('users', 'Users', controller),
                      _buildTab('workers', 'Workers', controller),
                      _buildTab('bookings', 'Bookings', controller),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Obx(() {
              switch (controller.activeTab.value) {
                case 'overview':
                  return _buildOverview(controller);
                case 'users':
                  return _buildUsersList(controller);
                case 'workers':
                  return _buildWorkersList(controller);
                case 'bookings':
                  return _buildBookingsList(controller);
                default:
                  return const SizedBox.shrink();
              }
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(String key, String label, AdminDashboardController controller) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.activeTab.value = key,
        child: Obx(() {
          final isActive = controller.activeTab.value == key;
          return AnimatedContainer(
            duration: 200.ms,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: isActive ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: isActive ? AppColors.primary : Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildOverview(AdminDashboardController controller) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        // Alerts
        ...controller.alerts.map((alert) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: alert.type == 'warning' ? AppColors.accent.withOpacity(0.1) : AppColors.primary.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(LucideIcons.alertTriangle, size: 16, color: alert.type == 'warning' ? AppColors.accent : AppColors.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(alert.message, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
              Text(alert.time, style: TextStyle(color: Colors.grey[400], fontSize: 11)),
            ],
          ),
        )),
        const SizedBox(height: 12),
        // Stats Grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.3,
          ),
          itemCount: controller.overviewStats.length,
          itemBuilder: (context, index) {
            final stat = controller.overviewStats[index];
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(stat.icon, color: stat.color, size: 18),
                  const Spacer(),
                  Text(stat.value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(stat.change, style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.bold)),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        // Quick Actions
        Row(
          children: [
            _buildQuickAction('Verify Workers', '3 pending', LucideIcons.shield, AppColors.primary, () => controller.activeTab.value = 'workers'),
            const SizedBox(width: 12),
            _buildQuickAction('View Bookings', '520 this month', LucideIcons.trendingUp, AppColors.accent, () => controller.activeTab.value = 'bookings'),
          ],
        )
      ],
    ).animate().fade().slideY(begin: 0.05);
  }

  Widget _buildQuickAction(String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    Text(subtitle, style: TextStyle(color: Colors.grey[400], fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUsersList(AdminDashboardController controller) {
    return _buildListSearch(
      'Search users...',
      controller.users.map((u) => _buildUserTile(u)).toList(),
    );
  }

  Widget _buildWorkersList(AdminDashboardController controller) {
    return _buildListSearch(
      'Search workers...',
      controller.workers.map((w) => _buildWorkerTile(w)).toList(),
    );
  }

  Widget _buildBookingsList(AdminDashboardController controller) {
    return _buildListSearch(
      'Search bookings...',
      controller.bookings.map((b) => _buildBookingTile(b)).toList(),
    );
  }

  Widget _buildListSearch(String hint, List<Widget> items) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(24),
          child: TextField(
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(LucideIcons.search, size: 18),
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey[200]!)),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: items,
          ),
        ),
      ],
    ).animate().fade().slideY(begin: 0.05);
  }

  Widget _buildUserTile(Map<String, String> user) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(user['name']!.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.bold))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('${user['email']} • ${user['joined']}', style: TextStyle(color: Colors.grey[400], fontSize: 11)),
              ],
            ),
          ),
          _buildStatusBadge(user['status']!),
        ],
      ),
    );
  }

  Widget _buildWorkerTile(Map<String, dynamic> worker) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
                child: Center(child: Text(worker['name']!.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.bold))),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(worker['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text('${worker['service']} • ${worker['jobs']} jobs', style: TextStyle(color: Colors.grey[400], fontSize: 11)),
                  ],
                ),
              ),
              _buildStatusBadge(worker['status']!),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('⭐ ${worker['rating']}', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              Text('🛡 Trust: ${worker['trust']}', style: TextStyle(color: Colors.grey[500], fontSize: 11)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildBookingTile(Map<String, String> booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(booking['service']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  Text('${booking['id']} • ${booking['customer']} → ${booking['worker']}', style: TextStyle(color: Colors.grey[400], fontSize: 11)),
                ],
              ),
              _buildStatusBadge(booking['status']!),
            ],
          ),
          const SizedBox(height: 8),
          Text(booking['amount']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color = AppColors.success;
    if (status == 'Pending') color = AppColors.accent;
    if (status == 'In Progress') color = AppColors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
      child: Text(status, style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold)),
    );
  }
}
