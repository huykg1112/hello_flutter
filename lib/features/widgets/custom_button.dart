import 'package:flutter/material.dart';
import 'package:hello_flutter/core/theme/app_colors.dart';

/// File: lib/common/widgets/custom_button.dart
///
/// Mục đích:
/// - Tạo một widget Button tùy chỉnh có thể tái sử dụng.
/// - Có thể xử lý trạng thái loading để vô hiệu hóa nút và hiển thị vòng xoay.
///
/// Tại sao phải dùng?
/// - Tái sử dụng và nhất quán style cho các button.
/// - Xử lý trạng thái loading một cách gọn gàng ngay trong widget.
///
/// Ví dụ sử dụng:
/// ```dart
/// CustomButton(
///   text: 'ĐĂNG NHẬP',
///   onPressed: () { ... },
///   isLoading: state is AuthLoading,
/// )
/// ```

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      // Nếu đang loading hoặc không có hàm onPressed, nút sẽ bị vô hiệu hóa.
      onPressed: isLoading ? null : onPressed,
      // Style của button sẽ được lấy từ `ElevatedButtonTheme` trong `AppTheme`.
      child: isLoading
          // Nếu đang loading, hiển thị vòng xoay
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                color: AppColors.onPrimary,
                strokeWidth: 2.0,
              ),
            )
          // Ngược lại, hiển thị text
          : Text(text),
    );
  }
}
