import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';

class WorkerBottomNav extends StatelessWidget {
  const WorkerBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildItem(LucideIcons.layoutDashboard, 'Dashboard', Routes.WORKER_DASHBOARD, currentRoute == Routes.WORKER_DASHBOARD),
          _buildItem(LucideIcons.listTodo, 'Orders', Routes.WORKER_ORDERS, currentRoute == Routes.WORKER_ORDERS),
          _buildItem(LucideIcons.user, 'Profile', Routes.WORKER_PROFILE, currentRoute == Routes.WORKER_PROFILE),
          _buildItem(LucideIcons.settings, 'Settings', Routes.WORKER_SETTINGS, currentRoute == Routes.WORKER_SETTINGS),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, String label, String route, bool isActive) {
    return GestureDetector(
      onTap: () {
        if (!isActive) Get.toNamed(route);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : Colors.grey[400],
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
              color: isActive ? AppColors.primary : Colors.grey[400],
            ),
          ),
        ],
      ),
    );
  }
}
