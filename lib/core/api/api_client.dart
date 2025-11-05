/// File: lib/core/api/api_client.dart
///
/// Mục đích:
/// - Tạo một lớp trừu tượng để thực hiện các cuộc gọi API (HTTP requests).
/// - Đóng gói và cấu hình một HTTP client (ở đây là Dio) để sử dụng trong toàn bộ ứng dụng.
/// - Quản lý các cấu hình chung cho API như Base URL, timeout, và interceptors.
///
/// Tại sao phải dùng?
/// - Tái sử dụng code: Thay vì cấu hình Dio ở nhiều nơi, bạn chỉ cần làm một lần ở đây.
/// - Dễ bảo trì: Nếu muốn đổi HTTP client từ Dio sang http, bạn chỉ cần sửa file này.
/// - Xử lý tập trung: Có thể thêm logic chung cho tất cả các request/response/error thông qua Interceptors.
///
/// Khi nào dùng?
/// - Bất cứ khi nào bạn cần gọi một API từ bên ngoài.
/// - Các `DataSource` trong tầng Data sẽ sử dụng `ApiClient` này để lấy dữ liệu từ mạng.

import 'package:dio/dio.dart';
import 'package:hello_flutter/core/config/app_config.dart';

class ApiClient {
  final Dio _dio;

  ApiClient(this._dio) {
    // Cấu hình các tùy chọn mặc định cho Dio instance
    _dio.options.baseUrl = AppConfig.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 5); // 5 giây
    _dio.options.receiveTimeout = const Duration(seconds: 3); // 3 giây

    // Thêm Interceptors để xử lý request, response và error một cách tập trung
    _dio.interceptors.add(InterceptorsWrapper(
      /// [onRequest] được gọi trước khi một request được gửi đi.
      ///
      /// Ví dụ sử dụng:
      /// - Thêm access token hoặc API key vào header của mỗi request.
      /// - Ghi log thông tin về request.
      onRequest: (options, handler) {
        print('REQUEST[${options.method}] => PATH: ${options.path}');
        // Ví dụ: Thêm token xác thực vào header
        // String? token = await SecureStorage.getToken();
        // if (token != null) {
        //   options.headers['Authorization'] = 'Bearer $token';
        // }
        options.headers['Authorization'] = 'Bearer ${AppConfig.apiKey}';
        return handler.next(options); // Tiếp tục gửi request
      },

      /// [onResponse] được gọi khi nhận được một response thành công.
      ///
      /// Ví dụ sử dụng:
      /// - Ghi log thông tin response.
      /// - Xử lý trước dữ liệu trả về (ví dụ: giải mã).
      onResponse: (response, handler) {
        print('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
        return handler.next(response); // Tiếp tục xử lý response
      },

      /// [onError] được gọi khi có lỗi xảy ra trong quá trình request.
      ///
      /// Ví dụ sử dụng:
      /// - Xử lý lỗi mạng, lỗi server.
      /// - Tự động refresh token khi nhận được lỗi 401 Unauthorized.
      onError: (DioException e, handler) {
        print('ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}');
        // Ví dụ: Xử lý lỗi token hết hạn
        // if (e.response?.statusCode == 401) {
        //   // Logic refresh token...
        // }
        return handler.next(e); // Tiếp tục để các lớp khác xử lý lỗi
      },
    ));
  }

  /// Phương thức [get] để thực hiện GET request.
  ///
  /// [path]: Đường dẫn của endpoint (ví dụ: '/users').
  /// [queryParameters]: Các tham số truy vấn (ví dụ: {'page': 1, 'limit': 10}).
  ///
  /// Ví dụ cách gọi trong một DataSource:
  /// ```dart
  /// Future<UserModel> getUser(String id) async {
  ///   final response = await apiClient.get('/users/$id');
  ///   return UserModel.fromJson(response.data);
  /// }
  /// ```
  Future<Response> get(String path, {Map<String, dynamic>? queryParameters}) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }

  /// Phương thức [post] để thực hiện POST request.
  ///
  /// [path]: Đường dẫn của endpoint (ví dụ: '/login').
  /// [data]: Dữ liệu gửi đi trong body của request (thường là một Map hoặc FormData).
  ///
  /// Ví dụ cách gọi trong một DataSource:
  /// ```dart
  /// Future<AuthToken> login(String email, String password) async {
  ///   final response = await apiClient.post('/login', data: {
  ///     'email': email,
  ///     'password': password,
  ///   });
  ///   return AuthToken.fromJson(response.data);
  /// }
  /// ```
  Future<Response> post(String path, {data}) async {
    return await _dio.post(path, data: data);
  }

  // Bạn có thể thêm các phương thức khác như put, delete, patch tương tự.
}
