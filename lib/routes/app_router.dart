import 'package:go_router/go_router.dart';
import 'package:hello_flutter/features/home/presentation/screens/home_screen.dart';
import 'package:hello_flutter/features/initial/presentation/screens/initial_screen.dart';
import 'package:hello_flutter/features/auth/presentation/screens/login_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: "/",
      name: "home",
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: "/initial",
      name: "initial",
      builder: (context, state) => const InitialScreen(),
    ),
    GoRoute(
      path: "/login",
      name: "login",
      builder: (context, state) => LoginScreen(),
    )
    // Define your routes here
  ],
);