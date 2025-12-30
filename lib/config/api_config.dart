class ApiConfig {
  static const String baseUrl = 'https://backend-mobile-07w8.onrender.com';

  static const String register = '$baseUrl/register.php';
  static const String login = '$baseUrl/login.php';
  static const String getServices = '$baseUrl/get_services.php';
  static const String bookService = '$baseUrl/book_service.php';
  static const String getBookings = '$baseUrl/get_bookings.php';
  static const String cancelBooking = '$baseUrl/cancel_booking.php';

  static const String adminGetAllBookings =
      '$baseUrl/admin_get_all_bookings.php';
  static const String adminUpdateBookingStatus =
      '$baseUrl/admin_update_booking_status.php';
  static const String adminAddService = '$baseUrl/admin_add_service.php';
  static const String adminUpdateService = '$baseUrl/admin_update_service.php';
  static const String adminDeleteService = '$baseUrl/admin_delete_service.php';
}
