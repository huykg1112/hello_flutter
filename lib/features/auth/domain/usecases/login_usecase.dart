import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:hello_flutter/core/error/failures.dart';
import 'package:hello_flutter/core/usecases/usecase.dart';
import 'package:hello_flutter/features/auth/domain/entities/user.dart';
import 'package:hello_flutter/features/auth/domain/repositories/auth_repository.dart';

/// LoginUseCase chịu trách nhiệm cho logic nghiệp vụ của việc đăng nhập.
class LoginUseCase implements UseCase<User, LoginParams> {
  final AuthRepository repository;

  /// UseCase này phụ thuộc vào một `AuthRepository`.
  /// Chúng ta sẽ "tiêm" (inject) repository này vào thông qua constructor.
  LoginUseCase(this.repository);

  /// Khi use case được gọi, nó chỉ đơn giản là ủy quyền cho phương thức `login` của repository.
  @override
  Future<Either<Failure, User>> call(LoginParams params) async {
    return await repository.login(email: params.email, password: params.password);
  }
}

/// [LoginParams] là lớp chứa các tham số cần thiết cho việc đăng nhập.
/// Sử dụng một lớp riêng giúp code rõ ràng và dễ mở rộng hơn.
class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}