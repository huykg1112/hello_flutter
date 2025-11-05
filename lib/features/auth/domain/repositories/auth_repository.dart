import 'package:dartz/dartz.dart';
import 'package:hello_flutter/core/error/failures.dart';
import 'package:hello_flutter/features/auth/domain/entities/user.dart';

/// AuthRepository là một lớp trừu tượng (hợp đồng) định nghĩa các phương thức
/// mà tầng Data phải triển khai.
/// Tầng Domain chỉ quan tâm đến "cần làm gì" (login), không quan tâm "làm như thế nào" (gọi API, đọc DB...).
abstract class AuthRepository {
  /// Phương thức đăng nhập.
  ///
  /// [email]: Email của người dùng.
  /// [password]: Mật khẩu của người dùng.
  ///
  /// Trả về `Either<Failure, User>`:
  /// - `Left<Failure>`: Nếu đăng nhập thất bại, chứa thông tin lỗi.
  /// - `Right<User>`: Nếu đăng nhập thành công, chứa thông tin người dùng.
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  // Bạn có thể thêm các phương thức khác ở đây, ví dụ:
  // Future<Either<Failure, void>> logout();
  // Future<Either<Failure, User>> register({required String name, required String email, required String password});
}