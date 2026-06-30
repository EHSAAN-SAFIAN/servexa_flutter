import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../providers/api_client.dart';

class BookingRepository {
  final ApiClient _apiClient = ApiClient();
  
  Future<Map<String, dynamic>> createBooking({
    required int worker,
    required int address,
    required String scheduledAt,
    required double totalPrice,
    String? notes,
  }) async {
    try {
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      
      final response = await _apiClient.post('/bookings/create/', data: {
        'worker': worker,
        'address': address,
        'scheduled_at': scheduledAt,
        'total_price': totalPrice,
        if (notes != null) 'notes': notes,
      });
      
      Get.back();
      Get.snackbar('Success', 'Booking created successfully.');
      return response.data;
    } catch (e) {
      Get.back();
      Get.snackbar('Error', 'Booking creation failed.');
      rethrow;
    }
  }
  
  Future<List<dynamic>> getMyOrders() async {
    try {
      final response = await _apiClient.get('/bookings/my-orders/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load orders.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> getBookingDetail(int bookingId) async {
    try {
      final response = await _apiClient.get('/bookings/$bookingId/');
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load booking details.');
      rethrow;
    }
  }
  
  Future<Map<String, dynamic>> updateStatus(int bookingId, String status) async {
    try {
      final response = await _apiClient.patch('/bookings/$bookingId/', data: {'status': status});
      return response.data;
    } catch (e) {
      Get.snackbar('Error', 'Failed to update booking status.');
      rethrow;
    }
  }
}
