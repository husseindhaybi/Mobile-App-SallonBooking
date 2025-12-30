class Booking {
  final int id;
  final String bookingDate;
  final String bookingTime;
  final String status;
  final String? notes;
  final ServiceInfo service;

  Booking({
    required this.id,
    required this.bookingDate,
    required this.bookingTime,
    required this.status,
    this.notes,
    required this.service,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
      bookingDate: json['booking_date'],
      bookingTime: json['booking_time'],
      status: json['status'],
      notes: json['notes'],
      service: ServiceInfo.fromJson(json['service']),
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
