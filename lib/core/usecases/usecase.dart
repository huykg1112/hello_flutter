/// File: lib/core/usecases/usecase.dart
///
/// Mục đích:
/// - Định nghĩa một hợp đồng (abstract class) chung cho tất cả các UseCase trong ứng dụng.
/// - Một UseCase đại diện cho một tác vụ nghiệp vụ cụ thể (ví dụ: "Đăng nhập người dùng", "Lấy danh sách sản phẩm").
///
/// Tại sao phải dùng?
/// - Thống nhất cấu trúc: Đảm bảo tất cả các UseCase đều có cùng một phương thức để thực thi (`call`).
/// - Tuân thủ Clean Architecture: UseCase thuộc về tầng Domain và chứa logic nghiệp vụ, không phụ thuộc vào UI hay Data.
/// - Dễ dàng test: Vì mỗi UseCase chỉ làm một việc, bạn có thể test logic nghiệp vụ một cách độc lập.
///
/// Khi nào dùng?
/// - Mỗi khi bạn cần định nghĩa một logic nghiệp vụ cho một tính năng.
/// - Ví dụ: `LoginUserUseCase`, `GetProductsUseCase`, `AddProductToCartUseCase`.

import 'package:hello_flutter/core/error/failures.dart';
import 'package:dartz/dartz.dart'; // Package để sử dụng kiểu Either

/// [UseCase] là một lớp trừu tượng.
/// [Type]: Kiểu dữ liệu trả về khi thành công.
/// [Params]: Kiểu dữ liệu của các tham số truyền vào để thực thi use case.
abstract class UseCase<Type, Params> {
  /// Phương thức `call` cho phép bạn thực thi use case như một hàm.
  /// Ví dụ: `loginUseCase(LoginParams(email, password))`
  ///
  /// Trả về `Future<Either<Failure, Type>>`:
  /// - `Future`: Vì các tác vụ thường là bất đồng bộ (như gọi API).
  /// - `Either`: Một kiểu dữ liệu có thể chứa một trong hai giá trị:
  ///   - `Left<Failure>`: Nếu tác vụ thất bại, chứa một đối tượng `Failure`.
  ///   - `Right<Type>`: Nếu tác vụ thành công, chứa dữ liệu kiểu `Type`.
  Future<Either<Failure, Type>> call(Params params);
}

/// [NoParams] là một lớp trống được sử dụng khi một use case không cần tham số đầu vào.
///
/// Ví dụ: Use case lấy danh sách tất cả sản phẩm không cần tham số.
/// `class GetProductsUseCase extends UseCase<List<Product>, NoParams> { ... }`
/// Khi gọi: `getProductsUseCase(NoParams())`
class NoParams {}
