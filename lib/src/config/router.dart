import 'package:go_router/go_router.dart';
import 'package:inventory_system/src/screens/login_screen.dart';
import 'package:inventory_system/src/screens/register_screen.dart';
import 'package:inventory_system/src/screens/report_screen.dart';

class AppRoutes {
  static const String login = '/';
  static const String register = '/register';
  static const String report = '/report';
}

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
      routes: [
        GoRoute(
          path: 'register',
          name: 'register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: 'report',
          name: 'report',
          builder: (context, state) => const ReportScreen(),
        ),
      ],
    ),
  ],
);
