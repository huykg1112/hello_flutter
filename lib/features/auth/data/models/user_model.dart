import 'package:hello_flutter/features/auth/domain/entities/user.dart';

/// UserModel là lớp Data Transfer Object (DTO).
/// Nó kế thừa từ User entity và thêm vào các phương thức để làm việc với dữ liệu thô (JSON).
class UserModel extends User {
  UserModel({
    required String id,
    required String name,
    required String email,
  }) : super(id: id, name: name, email: email);

  /// [fromJson] là một factory constructor để tạo một instance `UserModel` từ một `Map` (thường là kết quả decode từ JSON).
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
    );
  }

  /// [toJson] là một phương thức để chuyển đổi instance `UserModel` thành một `Map`.
  /// Hữu ích khi bạn cần gửi dữ liệu lên server.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
    };
  }
}