import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({
    super.key,
  }); // đây là constructor của class InitialScreen, nó nhận một tham số tùy chọn key và truyền nó cho constructor của lớp cha StatelessWidget thông qua super.key.

  //   @override
  //   Widget build(BuildContext context) {
  //     return Scaffold(
  //       //Scaffold là một widget trong Flutter cung cấp cấu trúc cơ bản để xây dựng giao diện người dùng theo phong cách Material Design.
  //       backgroundColor: Colors.grey.shade200,
  //       body: SafeArea(
  //         child: SingleChildScrollView(
  //           child: Column(
  //             children: [
  //               /// ---------------------------
  //               /// ẢNH NỀN PHÍA TRÊN
  //               /// ---------------------------
  //               // ClipOval() //dùng để cắt một widget con thành hình bầu dục hoặc hình tròn.
  //               ClipRRect( //dùng để cắt một widget con thành hình chữ nhật với các góc được bo tròn.
  //                 borderRadius: const BorderRadius.only(
  //                   bottomLeft: Radius.circular(30),
  //                   bottomRight: Radius.circular(30),
  //                 ),
  //                 child: Image.asset(
  //                   'assets/images/banner.png',
  //                   width: double.infinity, // chiều rộng của hình ảnh sẽ mở rộng để lấp đầy không gian ngang có sẵn.
  //                   //chiều cao full màng hình
  //                   height: 300,
  //                   fit: BoxFit.cover, // thuộc tính fit được đặt thành BoxFit.cover, có nghĩa là hình ảnh sẽ được phóng to hoặc thu nhỏ để bao phủ toàn bộ vùng hiển thị mà không làm mất tỷ lệ khung hình của nó.
  //                 ),
  //               ) ,
  //               // const SizedBox(height: 20),  // tạo một khoảng trống có chiều cao 20 pixel giữa các widget trong cột.
  //               /// ---------------------------
  //               ///  KHỐI NỘI DUNG TRẮNG
  //               /// ---------------------------
  //               Container(
  //                 width: double.maxFinite,
  //                 // margin: const EdgeInsets.symmetric(horizontal: 20),// tạo một khoảng cách bên trái và bên phải của Container là 20 pixel.
  //                 padding: const EdgeInsets.fromLTRB(10, 50, 10, 20), // tạo một khoảng cách bên trong Container là 20 pixel ở tất cả các phía.
  //                 decoration: BoxDecoration( // dùng để trang trí giao diện của Container.
  //                   color: Colors.white, // màu nền của Container được đặt thành màu trắng.
  //                   borderRadius: BorderRadius.circular(0), // các góc của Container được bo tròn với bán kính 15 pixel.
  //                   boxShadow: [ // tạo hiệu ứng bóng đổ cho Container.
  //                     BoxShadow(
  //                       color: Colors.black.withOpacity(0.05), // màu sắc của bóng đổ là màu xám với độ mờ 50%.
  //                       spreadRadius: 2, // bán kính lan tỏa của bóng đổ là 2 pixel.
  //                       blurRadius: 10, // bán kính làm mờ của bóng đổ là 5 pixel.
  //                       offset: const Offset(0, 4), // vị trí của bóng đổ được dịch chuyển 3 pixel xuống dưới so với vị trí gốc.
  //                     ),
  //                   ],
  //                 ),
  //                 child: Column(
  //                   crossAxisAlignment: CrossAxisAlignment.center,
  //                   children: [
  //                     Text(
  //                       "Welcome to the app &\nlet's get started",
  //                       textAlign: TextAlign.center,
  //                       style: TextStyle(
  //                         fontSize: 26,
  //                         fontWeight: FontWeight.w800,
  //                         color: Colors.black87,
  //                       ),
  //                     ),
  //                      const SizedBox(height: 10),
  //                     /// Subtitle
  //                     Text(
  //                       "This app is the best app, thank you for downloading it.\nYou won’t regret using it.",
  //                       textAlign: TextAlign.center,
  //                       style: TextStyle(
  //                         fontSize: 14,
  //                         color: Colors.grey.shade700,
  //                       ),
  //                     ),
  //                   ],

  //                 ),
  //               )
  //             ],

  //           ),
  //         ), // SingleChildScrollView là một widget trong Flutter cho phép cuộn nội dung khi nó vượt quá kích thước của vùng hiển thị.
  //       ), // SafeArea là một widget trong Flutter giúp đảm bảo rằng nội dung của ứng dụng không bị che khuất bởi các phần tử hệ thống như notch, thanh trạng thái, hoặc thanh điều hướng.
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        //
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/banner.png', // Đổi lại đúng ảnh của bạn
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SlideInUp(
              duration: const Duration(milliseconds: 800),
              from: 500,
              curve: Curves.easeOut,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 40,
                ),
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 32),
                    // Title
                    const Text(
                      "Welcome to the app & let's get started",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Subtitle
                    const Text(
                      "This app is the best app, thank you for downloading it.\nYou won't regret using it.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Sign up button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade500,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Sign up",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Log in button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade500,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Log in",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(height: 100),

                    // Terms text
                    const Text(
                      "By signing up, I agree to the Terms and Conditions\nand Privacy Policy.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: BottomAppBar(
      //   // Đây là một thanh điều hướng nằm ở dưới cùng của màn hình.
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.spaceAround,
      //     children: [
      //       IconButton(
      //         icon: const Icon(Icons.home),
      //         onPressed: () {
      //           // Use GoRouter to go to home. `go` replaces the location.
      //           context.go('/');
      //         },
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
