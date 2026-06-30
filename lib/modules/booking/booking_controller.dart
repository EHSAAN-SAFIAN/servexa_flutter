import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/address.dart';
import '../../data/repositories/booking_repository.dart';

class BookingController extends GetxController {
  var addresses = <Address>[].obs;
  var isLoading = false.obs;
  var selectedAddress = Rxn<Address>();
  var selectedDate = Rxn<DateTime>();
  var selectedTime = ''.obs;
  var notes = ''.obs;

  final BookingRepository _bookingRepository = BookingRepository();

  // Form controllers
  final notesController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      // Worker ID should be passed as argument
    }
    notesController.addListener(() {
      notes.value = notesController.text;
    });
  }

  Future<void> fetchAddresses() async {
    // TODO: Implement address fetching
    // For now, use mock data
    addresses.value = [
      Address(
        id: 1,
        label: 'Home',
        addressLine: '123 Main Street',
        city: 'New York',
        zipCode: '10001',
        isDefault: true,
      ),
    ];
    if (addresses.isNotEmpty) {
      selectedAddress.value = addresses.firstWhere((a) => a.isDefault, orElse: () => addresses.first);
    }
  }

  void selectAddress(Address address) {
    selectedAddress.value = address;
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }

  void selectTime(String time) {
    selectedTime.value = time;
  }

  Future<void> createBooking(int workerId, double totalPrice) async {
    if (selectedAddress.value == null) {
      Get.snackbar('Error', 'Please select an address');
      return;
    }

    if (selectedDate.value == null) {
      Get.snackbar('Error', 'Please select a date');
      return;
    }

    if (selectedTime.value.isEmpty) {
      Get.snackbar('Error', 'Please select a time');
      return;
    }

    isLoading.value = true;
    try {
      final scheduledAt = '${selectedDate.value!.toIso8601String()}T${selectedTime.value}';
      
      await _bookingRepository.createBooking(
        worker: workerId,
        address: selectedAddress.value!.id,
        scheduledAt: scheduledAt,
        totalPrice: totalPrice,
        notes: notes.value.isEmpty ? null : notes.value,
      );

      Get.snackbar('Success', 'Booking created successfully');
      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar('Error', 'Failed to create booking');
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToAddAddress() {
    Get.snackbar('Info', 'Add address feature coming soon');
  }

  @override
  void onClose() {
    notesController.dispose();
    super.onClose();
  }
}
