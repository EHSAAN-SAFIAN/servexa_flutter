import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../widgets/worker_bottom_nav.dart';

class MockWorkerDashboardController extends GetxController {
  final List<DashboardStat> stats = [
    DashboardStat(icon: LucideIcons.dollarSign, label: "This Month", value: "\$2,840", change: "+12%", color: AppColors.primary),
    DashboardStat(icon: LucideIcons.briefcase, label: "Jobs Done", value: "47", change: "+8%", color: AppColors.accent),
    DashboardStat(icon: LucideIcons.star, label: "Rating", value: "4.9", change: "+0.1", color: AppColors.accent),
    DashboardStat(icon: LucideIcons.trendingUp, label: "Trust Score", value: "98%", change: "+2%", color: AppColors.success),
  ];

  final List<PendingRequest> pendingRequests = [
    PendingRequest(id: 1, service: "AC Repair", customer: "David K.", distance: "1.2 km", budget: "\$80-120", time: "5 min ago"),
    PendingRequest(id: 2, service: "Wiring Fix", customer: "Sarah M.", distance: "3.5 km", budget: "\$60-90", time: "12 min ago"),
  ];

  final List<RecentJob> recentJobs = [
    RecentJob(id: 1, service: "Electrical Wiring", customer: "Jessica L.", amount: "\$120", time: "2h ago"),
    RecentJob(id: 2, service: "Panel Upgrade", customer: "Tom R.", amount: "\$350", time: "Yesterday"),
    RecentJob(id: 3, service: "Light Installation", customer: "Maria G.", amount: "\$85", time: "2 days ago"),
  ];
}

class DashboardStat {
  final IconData icon;
  final String label;
  final String value;
  final String change;
  final Color color;
  DashboardStat({required this.icon, required this.label, required this.value, required this.change, required this.color});
}

class PendingRequest {
  final int id;
  final String service;
  final String customer;
  final String distance;
  final String budget;
  final String time;
  PendingRequest({required this.id, required this.service, required this.customer, required this.distance, required this.budget, required this.time});
}

class RecentJob {
  final int id;
  final String service;
  final String customer;
  final String amount;
  final String time;
  RecentJob({required this.id, required this.service, required this.customer, required this.amount, required this.time});
}

class WorkerDashboardView extends GetView<MockWorkerDashboardController> {
  const WorkerDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockWorkerDashboardController());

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
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Welcome back,', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
                              const Text('Alex Rivera', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          Row(
                            children: [
                              _buildHeaderButton(LucideIcons.logOut, () {}, isDestructive: true),
                              const SizedBox(width: 12),
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                                ),
                                child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                              ),
                            ],
                          )
                        ],
                      ),
                      const SizedBox(height: 32),
                      // Earnings Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.white.withOpacity(0.1)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Total Earnings', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13, fontWeight: FontWeight.w500)),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Text('\$12,450', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
                                const SizedBox(width: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                                  child: const Text('+15%', style: TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 10)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text('Lifetime • 234 jobs completed', style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 11)),
                          ],
                        ),
                      ).animate().fade().scale(begin: const Offset(0.9, 0.9)),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 120),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 24),
                    // Stats Grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: controller.stats.length,
                      itemBuilder: (context, index) {
                        final stat = controller.stats[index];
                        return Container(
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
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(color: stat.color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                                    child: Icon(stat.icon, color: stat.color, size: 20),
                                  ),
                                  Text(stat.change, style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.bold, fontSize: 10)),
                                ],
                              ),
                              const Spacer(),
                              Text(stat.value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                              Text(stat.label.toUpperCase(), style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                            ],
                          ),
                        ).animate().fade(delay: (index * 100).ms).slideY(begin: 0.1);
                      },
                    ),
                    const SizedBox(height: 32),

                    // New Requests
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('New Requests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                          child: Text('${controller.pendingRequests.length} pending', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 10)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ...controller.pendingRequests.map((req) => _buildRequestCard(req)),
                    const SizedBox(height: 32),

                    // Recent Jobs
                    const Text('Recent Jobs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    ...controller.recentJobs.map((job) => _buildRecentJobCard(job)),
                  ]),
                ),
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

  Widget _buildHeaderButton(IconData icon, VoidCallback onTap, {bool isDestructive = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: isDestructive ? const Color(0xFFDC2626).withOpacity(0.2) : Colors.white.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Icon(icon, color: isDestructive ? const Color(0xFFDC2626) : Colors.white, size: 20),
      ),
    );
  }

  Widget _buildRequestCard(PendingRequest req) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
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
                  Text(req.service, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('${req.customer} • ${req.distance}', style: TextStyle(color: Colors.grey[500], fontSize: 14)),
                ],
              ),
              Text(req.time, style: TextStyle(color: Colors.grey[400], fontSize: 11, fontStyle: FontStyle.italic)),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('BUDGET EST.', style: TextStyle(color: Colors.grey[400], fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
                  Text(req.budget, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
              Row(
                children: [
                  _buildButton('Decline', Colors.white, Colors.grey[600]!, () {}),
                  const SizedBox(width: 8),
                  _buildButton('Accept', AppColors.primary, Colors.white, () {}, isGradient: true),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildButton(String label, Color bgColor, Color textColor, VoidCallback onTap, {bool isGradient = false}) {
    return Container(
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
          minimumSize: const Size(80, 44),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        child: Text(label, style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 13)),
      ),
    );
  }

  Widget _buildRecentJobCard(RecentJob job) {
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
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: AppColors.success.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(LucideIcons.checkCircle, color: AppColors.success, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job.service, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('${job.customer} • ${job.time}', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
          Text(job.amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
