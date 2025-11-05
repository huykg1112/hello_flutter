import 'package:flutter/material.dart';

/// File: lib/core/theme/app_colors.dart
///
/// Mục đích:
/// - Định nghĩa và quản lý tập trung tất cả các màu sắc sử dụng trong ứng dụng.
///
/// Tại sao phải dùng?
/// - Nhất quán: Đảm bảo màu sắc được sử dụng đồng bộ trên toàn bộ ứng dụng.
/// - Dễ bảo trì: Khi cần thay đổi một màu (ví dụ: đổi màu thương hiệu), bạn chỉ cần sửa ở một nơi duy nhất.
/// - Dễ sử dụng: Cung cấp các tên màu có ý nghĩa (ví dụ: `primaryColor` thay vì `Color(0xFF6200EE)`).

class AppColors {
  // Màu chính
  static const Color primary = Color(0xFF6200EE);
  static const Color primaryVariant = Color(0xFF3700B3);
  static const Color secondary = Color(0xFF03DAC6);
  static const Color secondaryVariant = Color(0xFF018786);

  // Màu nền và bề mặt
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color error = Color(0xFFB00020);

  // Màu chữ
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFF000000);
  static const Color onBackground = Color(0xFF000000);
  static const Color onSurface = Color(0xFF000000);
  static const Color onError = Color(0xFFFFFFFF);

  // Màu trung tính
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFBDBDBD);
}

/// Giải thích về cách sử dụng màu sắc trong ứng dụng:
/// - Sử dụng các màu được định nghĩa trong [AppColors] thay vì hardcode màu trực tiếp.
/// - Ví dụ: Thay vì dùng `Color(0xFF6200EE)`, hãy dùng `AppColors.primary`.
/// - Điều này giúp mã nguồn dễ đọc hơn và dễ dàng thay đổi màu sắc sau này.