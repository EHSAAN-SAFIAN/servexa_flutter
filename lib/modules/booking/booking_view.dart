import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../routes/app_routes.dart';

class MockBookingController extends GetxController {
  var selectedDateIndex = 1.obs;
  var selectedTimeIndex = 3.obs;
  var bookingType = 'scheduled'.obs; // instant, scheduled
  
  final List<String> timeSlots = ["9:00 AM", "10:00 AM", "11:00 AM", "1:00 PM", "2:00 PM", "3:00 PM", "4:00 PM"];
  
  final List<Map<String, String>> dates = [
    {"day": "Mon", "date": "24", "month": "Mar"},
    {"day": "Tue", "date": "25", "month": "Mar"},
    {"day": "Wed", "date": "26", "month": "Mar"},
    {"day": "Thu", "date": "27", "month": "Mar"},
    {"day": "Fri", "date": "28", "month": "Mar"},
  ];

  void confirmBooking() {
    Get.toNamed(Routes.TRACKING);
  }
}

class BookingView extends GetView<MockBookingController> {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MockBookingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
                  ),
                  child: Row(
                    children: [
                      _buildHeaderButton(LucideIcons.arrowLeft, () => Get.back()),
                      const SizedBox(width: 16),
                      const Text('Book Service', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),

              SliverPadding(
                padding: const EdgeInsets.all(24),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Worker Summary
                    _buildWorkerSummary(),
                    const SizedBox(height: 32),

                    // Service Type
                    _buildSectionTitle('Service Type'),
                    const SizedBox(height: 16),
                    _buildServiceTypeToggle(),
                    const SizedBox(height: 32),

                    // Date Selection
                    Obx(() => controller.bookingType.value == 'scheduled'
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionTitle('Select Date', icon: LucideIcons.calendar),
                              const SizedBox(height: 16),
                              _buildDateSelector(),
                              const SizedBox(height: 32),
                            ],
                          ).animate().fade().slideY(begin: 0.1)
                        : const SizedBox.shrink()),

                    // Time Selection
                    Obx(() => controller.bookingType.value == 'scheduled'
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildSectionTitle('Select Time', icon: LucideIcons.clock),
                              const SizedBox(height: 16),
                              _buildTimeSelector(),
                              const SizedBox(height: 32),
                            ],
                          ).animate().fade().slideY(begin: 0.1)
                        : const SizedBox.shrink()),

                    // Address
                    _buildSectionTitle('Service Address', icon: LucideIcons.mapPin),
                    const SizedBox(height: 16),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Enter your address',
                        prefixIcon: Icon(LucideIcons.mapPin, size: 20),
                        fillColor: Colors.white,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: Colors.grey[200]!),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Price Summary
                    _buildPriceSummary(),
                    const SizedBox(height: 120),
                  ]),
                ),
              ),
            ],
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
                onPressed: controller.confirmBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                child: const Text('Confirm Booking — \$95.00', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Icon(icon, color: Colors.black, size: 20),
      ),
    );
  }

  Widget _buildWorkerSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey[100]!),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(child: Text('AR', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20))),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text('Master Electrician', style: TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('\$45/hr', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18)),
              Text('RATE', style: TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, {IconData? icon}) {
    return Row(
      children: [
        if (icon != null) ...[
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 8),
        ],
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildServiceTypeToggle() {
    return Row(
      children: [
        _buildTypeCard('Instant', 'ASAP delivery', LucideIcons.zap, 'instant'),
        const SizedBox(width: 16),
        _buildTypeCard('Scheduled', 'Pick a slot', LucideIcons.calendarCheck, 'scheduled'),
      ],
    );
  }

  Widget _buildTypeCard(String title, String subtitle, IconData icon, String type) {
    return Expanded(
      child: GestureDetector(
        onTap: () => controller.bookingType.value = type,
        child: Obx(() {
          final isActive = controller.bookingType.value == type;
          return AnimatedContainer(
            duration: 300.ms,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary.withOpacity(0.05) : Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: isActive ? AppColors.primary : Colors.grey[200]!, width: 2),
            ),
            child: Column(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.primary : Colors.grey[100],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: isActive ? Colors.white : Colors.grey),
                ),
                const SizedBox(height: 12),
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isActive ? AppColors.primary : Colors.black)),
                Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildDateSelector() {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: controller.dates.length,
        itemBuilder: (context, index) {
          final d = controller.dates[index];
          return Obx(() {
            final isActive = controller.selectedDateIndex.value == index;
            return GestureDetector(
              onTap: () => controller.selectedDateIndex.value = index,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 80,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  gradient: isActive ? AppColors.primaryGradient : null,
                  color: isActive ? null : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: isActive ? Colors.transparent : Colors.grey[200]!),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(d['day']!, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? Colors.white70 : Colors.grey)),
                    const SizedBox(height: 4),
                    Text(d['date']!, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: isActive ? Colors.white : Colors.black)),
                    const SizedBox(height: 4),
                    Text(d['month']!, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isActive ? Colors.white70 : Colors.grey)),
                  ],
                ),
              ),
            );
          });
        },
      ),
    );
  }

  Widget _buildTimeSelector() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(controller.timeSlots.length, (index) {
        return Obx(() {
          final isActive = controller.selectedTimeIndex.value == index;
          return GestureDetector(
            onTap: () => controller.selectedTimeIndex.value = index,
            child: AnimatedContainer(
              duration: 200.ms,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isActive ? AppColors.primaryGradient : null,
                color: isActive ? null : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isActive ? Colors.transparent : Colors.grey[200]!),
              ),
              child: Text(
                controller.timeSlots[index],
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: isActive ? Colors.white : Colors.black),
              ),
            ),
          );
        });
      }),
    );
  }

  Widget _buildPriceSummary() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: Column(
        children: [
          _buildPriceRow('Service fee (2 hrs est.)', '\$90.00'),
          const SizedBox(height: 12),
          _buildPriceRow('Platform fee', '\$5.00'),
          const SizedBox(height: 16),
          Divider(color: Colors.grey[200]),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text('Inclusive of all taxes', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                ],
              ),
              const Text('\$95.00', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 24)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, String price) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
        Text(price, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
