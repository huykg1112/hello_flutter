import 'package:dartz/dartz.dart';
import 'package:hello_flutter/core/error/exceptions.dart';
import 'package:hello_flutter/core/error/failures.dart';
import 'package:hello_flutter/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:hello_flutter/features/auth/domain/entities/user.dart';
import 'package:hello_flutter/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  // Bạn có thể thêm localDataSource và networkInfo ở đây
  // final AuthLocalDataSource localDataSource;
  // final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    // required this.localDataSource,
    // required this.networkInfo,
  });

  @override
  Future<Either<Failure, User>> login({required String email, required String password}) async {
    // if (await networkInfo.isConnected) { // Kiểm tra kết nối mạng
      try {
        final remoteUser = await remoteDataSource.login(email: email, password: password);
        // localDataSource.cacheUser(remoteUser); // Cache dữ liệu nếu cần
        return Right(remoteUser); // Trả về thành công với dữ liệu User
      } on ServerException {
        return Left(ServerFailure()); // Nếu có lỗi server, trả về ServerFailure
      }
    // } else {
    //   return Left(NetworkFailure()); // Nếu không có mạng, trả về NetworkFailure
    // }
  }
}