import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hello_flutter/core/theme/app_colors.dart';

/// File: lib/core/theme/app_theme.dart
///
/// Mục đích:
/// - Định nghĩa ThemeData chung cho ứng dụng, bao gồm bảng màu, font chữ,
///   style cho các widget như AppBar, Button, TextField...
///
/// Tại sao phải dùng?
/// - Nhất quán giao diện: Tất cả các widget trong app sẽ có cùng một style mặc định.
/// - Dễ dàng tùy chỉnh: Thay đổi giao diện của toàn bộ ứng dụng từ một file duy nhất.
/// - Hỗ trợ Dark Mode: Dễ dàng định nghĩa và chuyển đổi giữa theme sáng và tối.

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      
      // Cấu hình bảng màu
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        surface: AppColors.surface,
        background: AppColors.background,
        error: AppColors.error,
        onPrimary: AppColors.onPrimary,
        onSecondary: AppColors.onSecondary,
        onSurface: AppColors.onSurface,
        onBackground: AppColors.onBackground,
        onError: AppColors.onError,
      ),

      // Cấu hình font chữ
      // Sử dụng google_fonts để dễ dàng thêm các font tùy chỉnh.
      // Hãy thêm `google_fonts` vào pubspec.yaml
      textTheme: GoogleFonts.latoTextTheme(
        ThemeData.light().textTheme,
      ).copyWith(
        headlineLarge: const TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        headlineMedium: const TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        bodyLarge: const TextStyle(fontSize: 16.0, color: AppColors.textPrimary),
        bodyMedium: const TextStyle(fontSize: 14.0, color: AppColors.textSecondary),
      ),

      // Cấu hình style cho AppBar
      appBarTheme: const AppBarTheme(
        color: AppColors.primary,
        elevation: 4,
        iconTheme: IconThemeData(color: AppColors.onPrimary),
        titleTextStyle: TextStyle(
          color: AppColors.onPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Cấu hình style cho ElevatedButton
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimens.borderRadius),
          ),
          padding: const EdgeInsets.symmetric(
            vertical: AppDimens.paddingMedium,
            horizontal: AppDimens.paddingLarge,
          ),
        ),
      ),

      // Cấu hình style cho TextField
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadius),
          borderSide: const BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimens.borderRadius),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
        labelStyle: const TextStyle(color: AppColors.textSecondary),
      ),
    );
  }

  // Bạn có thể định nghĩa darkTheme tương tự ở đây
  // static ThemeData get darkTheme { ... }
}

/// File: lib/core/theme/app_dimens.dart
///
/// Mục đích:
/// - Định nghĩa và quản lý tập trung các giá trị kích thước (dimensions) như padding, margin,
///   border radius, kích thước font...
///
/// Tại sao phải dùng?
/// - Nhất quán: Đảm bảo khoảng cách và kích thước đồng bộ trên toàn bộ ứng dụng.
/// - Dễ bảo trì: Khi cần điều chỉnh lại layout, bạn chỉ cần sửa ở một nơi.

class AppDimens {
  // Padding & Margin
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;

  // Border Radius
  static const double borderRadius = 8.0;

  // Icon Size
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
}
