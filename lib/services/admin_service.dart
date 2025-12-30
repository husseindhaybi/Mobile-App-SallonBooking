import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class AdminBooking {
  final int id;
  final String bookingDate;
  final String bookingTime;
  final String status;
  final String? notes;
  final UserInfo user;
  final ServiceInfo service;

  AdminBooking({
    required this.id,
    required this.bookingDate,
    required this.bookingTime,
    required this.status,
    this.notes,
    required this.user,
    required this.service,
  });

  factory AdminBooking.fromJson(Map<String, dynamic> json) {
    return AdminBooking(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      bookingDate: json['booking_date'],
      bookingTime: json['booking_time'],
      status: json['status'],
      notes: json['notes'],
      user: UserInfo.fromJson(json['user']),
      service: ServiceInfo.fromJson(json['service']),
    );
  }
}

class UserInfo {
  final String name;
  final String email;
  final String phone;

  UserInfo({
    required this.name,
    required this.email,
    required this.phone,
  });

  factory UserInfo.fromJson(Map<String, dynamic> json) {
    return UserInfo(
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
    );
  }
}

class ServiceInfo {
  final String name;
  final String description;
  final double price;
  final int duration;

  ServiceInfo({
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
  });

  factory ServiceInfo.fromJson(Map<String, dynamic> json) {
    return ServiceInfo(
      name: json['name'],
      description: json['description'] ?? '',
      price: json['price'] is double
          ? json['price']
          : double.parse(json['price'].toString()),
      duration: json['duration'] is int
          ? json['duration']
          : int.parse(json['duration'].toString()),
    );
  }
}

class AdminService {
  Future<List<AdminBooking>> getAllBookings(int adminId) async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.adminGetAllBookings}?admin_id=$adminId'),
      );
      final data = jsonDecode(response.body);

      if (data['success']) {
        List<AdminBooking> bookings = (data['data'] as List)
            .map((json) => AdminBooking.fromJson(json))
            .toList();
        return bookings;
      }
      return [];
    } catch (e) {
      throw Exception('Failed to load bookings: $e');
    }
  }

  Future<Map<String, dynamic>> updateBookingStatus({
    required int adminId,
    required int bookingId,
    required String status,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.adminUpdateBookingStatus),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'admin_id': adminId,
          'booking_id': bookingId,
          'status': status,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> addService({
    required int adminId,
    required String name,
    required String description,
    required double price,
    required int duration,
    String? imageUrl,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.adminAddService),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'admin_id': adminId,
          'name': name,
          'description': description,
          'price': price,
          'duration': duration,
          'image_url': imageUrl ?? 'https://via.placeholder.com/150',
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> updateService({
    required int adminId,
    required int serviceId,
    required String name,
    required String description,
    required double price,
    required int duration,
    String? imageUrl,
  }) async {
    try {
      final body = {
        'admin_id': adminId,
        'service_id': serviceId,
        'name': name,
        'description': description,
        'price': price,
        'duration': duration,
      };

      if (imageUrl != null) {
        body['image_url'] = imageUrl;
      }

      final response = await http.post(
        Uri.parse(ApiConfig.adminUpdateService),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }

  Future<Map<String, dynamic>> deleteService({
    required int adminId,
    required int serviceId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConfig.adminDeleteService),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'admin_id': adminId,
          'service_id': serviceId,
        }),
      );

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': 'Connection error: $e'};
    }
  }
}
