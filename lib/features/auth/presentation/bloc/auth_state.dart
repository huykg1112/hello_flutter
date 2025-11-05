/// File: lib/features/auth/presentation/bloc/auth_state.dart
///
/// Mục đích:
/// - Định nghĩa các trạng thái (states) mà AuthBloc có thể có.
/// - UI sẽ lắng nghe các state này và tự vẽ lại tương ứng.

part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

/// Trạng thái ban đầu, chưa có hành động gì.
class AuthInitial extends AuthState {}

/// Trạng thái đang xử lý, ví dụ: đang gọi API đăng nhập.
/// UI có thể hiển thị một vòng xoay loading.
class AuthLoading extends AuthState {}

/// Trạng thái đăng nhập thành công.
/// Chứa thông tin người dùng đã đăng nhập.
class AuthSuccess extends AuthState {
  final User user;

  const AuthSuccess({required this.user});

  @override
  List<Object> get props => [user];
}

/// Trạng thái đăng nhập thất bại.
/// Chứa thông báo lỗi để hiển thị cho người dùng.
class AuthFailure extends AuthState {
  final String message;

  const AuthFailure({required this.message});

  @override
  List<Object> get props => [message];
}