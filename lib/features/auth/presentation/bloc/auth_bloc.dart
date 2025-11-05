
// ignore: dangling_library_doc_comments
/// Mục đích:
/// - Nhận các sự kiện từ UI (AuthEvent).
/// - Gọi các UseCase tương ứng để xử lý logic nghiệp vụ.
/// - Phát ra các trạng thái mới (AuthState) để UI cập nhật.

// ignore: depend_on_referenced_packages
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hello_flutter/features/auth/domain/entities/user.dart';
import 'package:hello_flutter/features/auth/domain/usecases/login_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;

  AuthBloc({required this.loginUseCase}) : super(AuthInitial()) {
    // Đăng ký bộ xử lý cho sự kiện LoginButtonPressed
    on<LoginButtonPressed>((event, emit) async {
      // Phát ra trạng thái Loading để UI hiển thị vòng xoay
      emit(AuthLoading());

      // Gọi use case để thực hiện đăng nhập
      final failureOrUser = await loginUseCase(
        LoginParams(email: event.email, password: event.password),
      );

      // Xử lý kết quả trả về từ use case
      failureOrUser.fold(
        (failure) {
          // Nếu thất bại (Left), phát ra trạng thái Failure với thông báo lỗi
          emit(const AuthFailure(message: 'Đăng nhập thất bại. Vui lòng thử lại.'));
        },
        (user) {
          // Nếu thành công (Right), phát ra trạng thái Success với thông tin user
          emit(AuthSuccess(user: user));
        },
      );
    });
  }
}