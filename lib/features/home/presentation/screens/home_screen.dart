import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // Return the page directly. The app-level router (`MaterialApp.router`)
    // defined in `main.dart` provides routing and app configuration. Avoid
    // creating a nested MaterialApp here which would create a separate
    // Navigator and prevent app-level routes (like '/initial') from being
    // resolved.
    return const MyHomePage(title: 'Hello World App for Flutter');
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState(); // tạo và trả về một thể hiện của lớp _MyHomePageState, đại diện cho trạng thái của widget MyHomePage.
}

class _MyHomePageState extends State<MyHomePage> { // lớp trạng thái liên kết với widget MyHomePage. Nó mở rộng lớp State<MyHomePage>, cho phép nó quản lý trạng thái và xây dựng giao diện người dùng cho widget MyHomePage.
  int _counter = 0; 

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

//button press vào để chuyển đến trang initial_screen.dart
  void _navigateToInitialScreen() {
    // Use GoRouter to navigate so the app-level router handles the route.
    // `push` adds to the navigation stack similarly to Navigator.pushNamed.
    context.push('/initial');
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton( //đây là một nút hành động nổi (Floating Action Button) trong Flutter.
        onPressed: _incrementCounter,
        tooltip: 'Increment', //tooltip là một chuỗi văn bản mô tả chức năng của nút. Khi người dùng nhấn và giữ nút, tooltip sẽ hiển thị để cung cấp thông tin bổ sung về hành động mà nút thực hiện.
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
      bottomNavigationBar: BottomAppBar( // Đây là một thanh điều hướng nằm ở dưới cùng của màn hình.
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home),
              onPressed: () {
                context.go('/login');
              },
            ),
            IconButton(
              icon: const Icon(Icons.next_plan),
              onPressed: _navigateToInitialScreen,
            ),
          ],
        ),
      ),
    );
  }
}
