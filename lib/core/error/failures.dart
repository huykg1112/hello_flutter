/// File: lib/core/error/failures.dart
///
/// Mục đích:
/// - Định nghĩa các lớp đại diện cho các loại lỗi khác nhau có thể xảy ra trong ứng dụng.
/// - Thay vì trả về `null` hoặc `throw Exception`, UseCase sẽ trả về một trong các lớp `Failure` này.
///
/// Tại sao phải dùng?
/// - Xử lý lỗi tường minh: Lớp Presentation (UI) có thể kiểm tra loại `Failure` và hiển thị thông báo lỗi phù hợp cho người dùng.
/// - Tách biệt lỗi: Giúp phân biệt rõ ràng giữa lỗi từ server (ví dụ: "Sai mật khẩu") và lỗi từ thiết bị (ví dụ: "Không có kết nối mạng").
///
/// Khi nào dùng?
/// - Khi một hoạt động có thể thất bại (ví dụ: gọi API, đọc/ghi database).
/// - Kết quả của một `UseCase` hoặc `Repository` sẽ là `Either<Failure, SuccessType>`.

/// Lớp cơ sở (abstract) cho tất cả các loại lỗi.
/// Các lớp Failure cụ thể sẽ kế thừa từ lớp này.
abstract class Failure {}

/// [ServerFailure] đại diện cho các lỗi xảy ra ở phía server.
///
/// Ví dụ:
/// - API trả về mã lỗi 500 (Internal Server Error).
/// - API trả về mã lỗi 400 (Bad Request) với một thông báo lỗi cụ thể.
/// Bạn có thể thêm một thuộc tính `message` để chứa thông báo lỗi từ server.
class ServerFailure extends Failure {}

/// [CacheFailure] đại diện cho các lỗi xảy ra khi tương tác với bộ nhớ đệm (cache) hoặc database local.
///
/// Ví dụ:
/// - Không thể ghi dữ liệu vào SharedPreferences.
/// - Không thể đọc dữ liệu từ database SQLite.
class CacheFailure extends Failure {}

/// [NetworkFailure] đại diện cho các lỗi liên quan đến kết nối mạng.
///
/// Ví dụ:
/// - Thiết bị không có kết nối internet.
/// - Không thể kết nối đến server (timeout).
class NetworkFailure extends Failure {}

// Bạn có thể định nghĩa thêm nhiều loại Failure khác tùy theo nhu cầu của dự án.
// Ví dụ:
// class AuthenticationFailure extends Failure {
//   final String message;
//   AuthenticationFailure(this.message);
// }
