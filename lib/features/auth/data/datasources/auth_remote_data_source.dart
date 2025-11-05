import 'package:hello_flutter/core/api/api_client.dart';
import 'package:hello_flutter/core/error/exceptions.dart';
import 'package:hello_flutter/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login({required String email, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSourceImpl({required this.client});

  @override
  Future<UserModel> login({required String email, required String password}) async {
    // Trong dự án thực tế, bạn sẽ gọi API thật
    // final response = await client.post('/login', data: {
    //   'email': email,
    //   'password': password,
    // });
    //
    // if (response.statusCode == 200) {
    //   return UserModel.fromJson(response.data['user']);
    // } else {
    //   throw ServerException();
    // }

    // ---- Giả lập dữ liệu để demo ----
    print('Calling Mock API to login with $email');
    await Future.delayed(const Duration(seconds: 2)); // Giả lập độ trễ mạng
    if (email == 'test@test.com' && password == '123') {
      // Giả lập response thành công từ API
      return UserModel.fromJson({
        'id': '1',
        'name': 'Test User',
        'email': 'test@test.com',
      });
    } else {
      // Giả lập lỗi từ API
      throw ServerException();
    }
  }
}