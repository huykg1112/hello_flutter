import 'package:flutter/material.dart';

/// File: lib/common/widgets/custom_text_field.dart
///
/// Mục đích:
/// - Tạo một widget TextFormField tùy chỉnh có thể tái sử dụng trong toàn bộ ứng dụng.
/// - Đóng gói các style và cấu hình chung để đảm bảo sự nhất quán.
///
/// Tại sao phải dùng?
/// - Tái sử dụng: Không cần lặp lại code `InputDecoration` ở nhiều nơi.
/// - Nhất quán: Mọi TextField trong ứng dụng sẽ có cùng một giao diện.
/// - Dễ bảo trì: Nếu muốn thay đổi style của tất cả TextField, bạn chỉ cần sửa file này.
///
/// Ví dụ sử dụng:
/// ```dart
/// CustomTextField(
///   controller: _emailController,
///   labelText: 'Email',
///   prefixIcon: Icons.email,
///   keyboardType: TextInputType.emailAddress,
/// )
/// ```

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.prefixIcon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    // Sử dụng TextFormField để có thêm tính năng validation
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      // Style của TextField sẽ được lấy từ `InputDecorationTheme` trong `AppTheme`.
      // Bạn có thể tùy chỉnh thêm ở đây nếu cần.
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
      ),
    );
  }
}

// Giải thích về cách sử dụng CustomTextField:
// - Để sử dụng CustomTextField, bạn chỉ cần truyền các tham số cần thiết như controller và labelText.
// - Các tham số khác như prefixIcon, obscureText, keyboardType và validator là tùy chọn.
// - Điều này giúp mã nguồn của bạn sạch sẽ và dễ đọc hơn khi sử dụng TextFormField.
// - Ví dụ
/// ```dart
/// CustomTextField(
///   controller: _emailController,
///   labelText: 'Email',
///   prefixIcon: Icons.email,
///   keyboardType: TextInputType.emailAddress,
/// )
/// ```
