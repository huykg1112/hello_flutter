import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hello_flutter/core/theme/app_colors.dart';

/// File: lib/core/utils/toast_utils.dart
///
/// Mục đích:
/// - Tạo một lớp tiện ích để hiển thị thông báo Toast một cách nhất quán.
/// - Đóng gói package `fluttertoast` để dễ dàng thay thế hoặc cấu hình sau này.
///
/// Tại sao phải dùng?
/// - Tái sử dụng code và đảm bảo tất cả các toast trong app có cùng một style.
/// - Nếu sau này bạn muốn đổi sang một package toast khác (ví dụ: `oktoast`),
///   bạn chỉ cần sửa logic bên trong lớp này.

class ToastUtils {
  static void showSuccess(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.green,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  static void showError(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppColors.error,
      textColor: AppColors.onError,
      fontSize: 16.0,
    );
  }

  static void showInfo(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black.withOpacity(0.7),
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }
}

/// Giải thích về cách sử dụng ToastUtils:
/// - Để hiển thị một thông báo thành công, gọi `ToastUtils.showSuccess("Thành công!")`.
/// - Để hiển thị một thông báo lỗi, gọi `ToastUtils.showError("Có lỗi xảy ra!")`.    
/// - Để hiển thị một thông báo thông tin, gọi `ToastUtils.showInfo("Đây là thông tin.")`.
/// - đểm giúp mã nguồn dễ đọc hơn và dễ dàng thay đổi cách hiển thị toast sau này.
