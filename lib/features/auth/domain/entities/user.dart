/// File: lib/features/auth/domain/entities/user.dart
///
/// Mục đích:
/// - Định nghĩa một Entity, là một đối tượng nghiệp vụ cốt lõi trong tầng Domain.
/// - Nó đại diện cho khái niệm 'User' trong ứng dụng của bạn, chỉ chứa các thuộc tính cần thiết cho logic nghiệp vụ.
///
/// Tại sao phải dùng?
/// - Tách biệt logic nghiệp vụ khỏi chi tiết triển khai: Entity này không biết gì về JSON, API hay database. Nó chỉ là một Plain Old Dart Object (PODO).
/// - Giúp ứng dụng không bị phụ thuộc vào cấu trúc dữ liệu của API. Nếu API thay đổi (ví dụ: đổi tên trường 'userName' thành 'name'), bạn chỉ cần cập nhật ở tầng Data (trong `UserModel`), còn tầng Domain và Presentation không bị ảnh hưởng.
///
/// Khi nào dùng?
/// - Khi bạn cần định nghĩa một đối tượng trung tâm cho một tính năng.
/// - Lớp Model ở tầng Data sẽ kế thừa hoặc chứa một Entity.
/// - Lớp Presentation (UI) sẽ nhận và hiển thị dữ liệu từ các đối tượng Entity này.

class User {
  final String id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });

  // Trong một Entity, chúng ta thường không có các phương thức như `fromJson` hay `toJson`.
  // Các phương thức đó thuộc về lớp Model ở tầng Data.
  //
  // Tuy nhiên, bạn có thể thêm các phương thức chứa logic nghiệp vụ thuần túy.
  // Ví dụ:
  // String get initials => name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '';
}
