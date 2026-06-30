import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;

    final tabs = [
      {'icon': LucideIcons.home, 'label': 'Home', 'path': Routes.HOME},
      {'icon': LucideIcons.search, 'label': 'Services', 'path': Routes.SERVICES},
      {'icon': LucideIcons.user, 'label': 'Profile', 'path': Routes.PROFILE},
      {'icon': LucideIcons.settings, 'label': 'Settings', 'path': Routes.SETTINGS},
    ];

    return Positioned(
      bottom: 24,
      left: 24,
      right: 24,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: AppColors.card.withOpacity(0.8),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 32,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(32),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: tabs.map((tab) {
                final isActive = currentRoute == tab['path'];
                return _buildItem(
                  tab['icon'] as IconData,
                  tab['label'] as String,
                  tab['path'] as String,
                  isActive,
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildItem(IconData icon, String label, String route, bool isActive) {
    return GestureDetector(
      onTap: () {
        if (!isActive) Get.toNamed(route);
      },
      child: Container(
        constraints: const BoxConstraints(minWidth: 64),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isActive)
              Container(
                margin: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
              ).animate().fadeIn(duration: 200.ms),
            Icon(
              icon,
              color: isActive ? AppColors.primary : Colors.grey.shade600,
              size: 20,
            ).animate().scale(
              duration: 200.ms,
              begin: const Offset(1, 1),
              end: isActive ? const Offset(1.1, 1.1) : const Offset(1, 1),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
                color: isActive ? AppColors.primary : Colors.grey.shade600.withOpacity(0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

