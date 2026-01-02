import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Khám phá Huế';
  static const String appVersion = '1.0.0';

  // Firebase Collections
  static const String hotelsCollection = 'hotels';
  static const String attractionsCollection = 'attractions';
  static const String foodsCollection = 'foods';
  static const String eventsCollection = 'events';
  static const String vehiclesCollection = 'vehicles';
  static const String bookingsCollection = 'bookings';
  static const String rentalsCollection = 'rentals';
  static const String usersCollection = 'users';
  static const String reviewsCollection = 'reviews';

  // Shared Preferences Keys
  static const String userIdKey = 'user_id';
  static const String isLoggedInKey = 'is_logged_in';
  static const String favoritesKey = 'favorites';

  // Categories
  static const List<String> attractionCategories = [
    'Tất cả',
    'Di tích lịch sử',
    'Lăng tẩm',
    'Chùa chiền',
    'Làng cổ',
    'Biển',
    'Chợ truyền thống',
  ];

  static const List<String> foodCategories = [
    'Tất cả',
    'Món chính',
    'Món ăn vặt',
    'Món ngọt',
    'Đồ uống',
  ];

  static const List<String> eventCategories = [
    'Tất cả',
    'Festival',
    'Biểu diễn',
    'Lễ hội truyền thống',
    'Chợ đêm',
  ];

  static const List<String> vehicleTypes = [
    'Tất cả',
    'Xe máy',
    'Xe đạp',
  ];

  // Error Messages
  static const String errorGeneric = 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  static const String errorNetwork = 'Không có kết nối mạng.';
  static const String errorAuth = 'Đăng nhập thất bại. Vui lòng kiểm tra lại.';

  // Success Messages
  static const String successBooking = 'Đặt phòng thành công!';
  static const String successRental = 'Thuê xe thành công!';
  static const String successReview = 'Đánh giá của bạn đã được gửi!';
}

// Color themes for each feature
class AppColors {
  // Primary Colors
  static const Color primaryColor = Color(0xFF4F46E5); // Indigo
  static const Color secondaryColor = Color(0xFFF59E0B); // Amber

  // Food Theme - Red-Orange (🔴 Ẩm thực: Đỏ-Cam)
  static const Color foodPrimary = Color(0xFFEF4444); // Red
  static const Color foodSecondary = Color(0xFFF97316); // Orange
  static const Color foodGradientStart = Color(0xFFDC2626);
  static const Color foodGradientEnd = Color(0xFFF59E0B);

  // Events Theme - Pink-Purple (🟣 Sự kiện: Hồng-Tím)
  static const Color eventPrimary = Color(0xFFEC4899); // Pink
  static const Color eventSecondary = Color(0xFF8B5CF6); // Purple
  static const Color eventGradientStart = Color(0xFFDB2777);
  static const Color eventGradientEnd = Color(0xFF7C3AED);

  // Vehicle Theme - Green-Teal (🟢 Thuê xe: Xanh lá-Xanh ngọc)
  static const Color vehiclePrimary = Color(0xFF10B981); // Green
  static const Color vehicleSecondary = Color(0xFF14B8A6); // Teal
  static const Color vehicleGradientStart = Color(0xFF059669);
  static const Color vehicleGradientEnd = Color(0xFF0D9488);

  // Hotel Theme - Blue-Purple (🔵 Khách sạn: Xanh dương-Tím)
  static const Color hotelPrimary = Color(0xFF3B82F6); // Blue
  static const Color hotelSecondary = Color(0xFF6366F1); // Indigo
  static const Color hotelGradientStart = Color(0xFF2563EB);
  static const Color hotelGradientEnd = Color(0xFF4F46E5);

  // Additional Colors
  static const Color successColor = Color(0xFF10B981);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);
}
