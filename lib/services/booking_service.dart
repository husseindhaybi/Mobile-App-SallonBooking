import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/booking.dart';
import '../models/service.dart';

class BookingService {
  Future<List<Service>> getServices() async {
    try {
      final response = await http.get(Uri.parse(ApiConfig.getServices));
      final data = jsonDecode(response.body);

      if (data['success']) {
        List<Service> services = (data['data'] as List)
            .map((json) => Service.fromJson(json))
            .toList();
        return services;
      }
      return [];
    } catch (e) {
      throw Exception('Failed to load services: $e');
    }
  }

  Future<Map<String, dynamic>> bookService({
    required int userId,
    required int serviceId,
    required String date,
    required String time,
    String? notes,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.bookService),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'user_id': userId,
          'service_id': serviceId,
          'booking_date': date,
          'booking_time': time,
          'notes': notes ?? '',
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<List<Booking>> getUserBookings(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.getBookings}?user_id=$userId'),
      );
      final data = jsonDecode(response.body);

      if (data['success']) {
        List<Booking> bookings = (data['data'] as List)
            .map((json) => Booking.fromJson(json))
            .toList();
        return bookings;
      }
      return [];
    } catch (e) {
      throw Exception('Failed to load bookings: $e');
    }
  }

  Future<Map<String, dynamic>> cancelBooking({
    required int bookingId,
    required int userId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.cancelBooking),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'booking_id': bookingId,
          'user_id': userId,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }
}
