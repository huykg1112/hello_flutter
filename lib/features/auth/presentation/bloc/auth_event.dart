/// File: lib/features/auth/presentation/bloc/auth_event.dart
///
/// Mục đích:
/// - Định nghĩa các sự kiện (events) mà UI có thể gửi đến AuthBloc.
/// - Mỗi lớp đại diện cho một hành động của người dùng.
part of 'auth_bloc.dart';


abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

/// Sự kiện được gửi khi người dùng nhấn nút đăng nhập.
class LoginButtonPressed extends AuthEvent {
  final String email;
  final String password;

  const LoginButtonPressed({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}