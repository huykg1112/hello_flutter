/// File: lib/injection_container.dart
///
/// Mục đích:
/// - Cấu hình Dependency Injection (DI) cho ứng dụng.
/// - DI là một kỹ thuật giúp cung cấp các đối tượng (dependencies) mà một lớp cần, thay vì lớp đó tự tạo ra chúng.
/// - Sử dụng package `get_it` như một Service Locator để đăng ký và lấy các dependency.
///
/// Tại sao phải dùng?
/// - Giảm sự phụ thuộc cứng (hard-coupling): Các lớp không cần biết cách tạo ra các dependency của chúng.
/// - Dễ dàng thay thế: Bạn có thể dễ dàng thay thế một implementation bằng một implementation khác (ví dụ: thay `AuthRepositoryImpl` bằng `MockAuthRepository` khi test).
/// - Quản lý tập trung: Tất cả các dependency được đăng ký ở một nơi duy nhất.
///
/// Khi nào dùng?
/// - Hàm `setupLocator()` được gọi một lần duy nhất khi ứng dụng khởi động.
/// - Bất cứ khi nào bạn cần một dependency đã được đăng ký, bạn chỉ cần gọi `getIt<T>()`.

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hello_flutter/core/api/api_client.dart';
import 'package:hello_flutter/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:hello_flutter/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:hello_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:hello_flutter/features/auth/domain/usecases/login_usecase.dart';
import 'package:hello_flutter/features/auth/presentation/bloc/auth_bloc.dart';

final getIt = GetIt.instance;

void setupLocator() {
  // ----------------- FEATURES: Auth -----------------

  // -- BLoC --
  // `registerFactory` tạo một instance mới mỗi khi được yêu cầu.
  // AuthBloc phụ thuộc vào LoginUseCase.
  getIt.registerFactory(
    () => AuthBloc(loginUseCase: getIt()),
  );

  // -- Use Cases --
  // `registerLazySingleton` tạo một instance duy nhất và tái sử dụng.
  // LoginUseCase phụ thuộc vào AuthRepository.
  getIt.registerLazySingleton(() => LoginUseCase(getIt()));

  // -- Repositories --
  // Đăng ký implementation cho abstract class.
  // AuthRepositoryImpl phụ thuộc vào AuthRemoteDataSource.
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: getIt()),
  );

  // -- Data Sources --
  // AuthRemoteDataSourceImpl phụ thuộc vào ApiClient.
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(client: getIt()),
  );


  // ----------------- CORE -----------------
  getIt.registerLazySingleton<Dio>(() => Dio());
  getIt.registerLazySingleton<ApiClient>(() => ApiClient(getIt<Dio>()));
}