/// File: lib/core/config/app_config.dart
///
/// Mục đích:
/// - Chứa các hằng số cấu hình cho toàn bộ ứng dụng.
/// - Tách biệt các giá trị cấu hình (như URL của API, API keys) ra khỏi logic code.
///
/// Tại sao phải dùng?
/// - Dễ dàng quản lý: Tất cả cấu hình quan trọng nằm ở một nơi.
/// - Dễ dàng thay đổi: Khi cần chuyển từ môi trường development sang production, bạn chỉ cần thay đổi giá trị ở file này.
/// - Bảo mật: Có thể sử dụng file này kết hợp với biến môi trường (environment variables) để không hardcode các thông tin nhạy cảm như API key vào code.
///
/// Khi nào dùng?
/// - Khi bạn có các giá trị không đổi trong suốt quá trình chạy app nhưng có thể thay đổi giữa các phiên bản hoặc môi trường (dev, staging, prod).
/// - Ví dụ: Base URL của API, API key, thời gian timeout mặc định, tên database...

class AppConfig {
  /// [baseUrl] là địa chỉ gốc của API server.
  /// Mọi request API sẽ được gửi đến domain này.
  /// Ví dụ: Nếu baseUrl là 'https://api.example.com' và bạn gọi endpoint '/users',
  /// request sẽ được gửi đến 'https://api.example.com/users'.
  static const String baseUrl = 'https://api.yourdomain.com';

  /// [apiKey] là khóa để xác thực với API.
  /// Nhiều dịch vụ yêu cầu một API key để cho phép truy cập vào tài nguyên của họ.
  /// **Lưu ý:** Trong dự án thực tế, không nên hardcode API key trực tiếp ở đây.
  /// Thay vào đó, hãy sử dụng các kỹ thuật như .env file và package `flutter_dotenv` để bảo mật hơn.
  static const String apiKey = 'YOUR_API_KEY';
}
