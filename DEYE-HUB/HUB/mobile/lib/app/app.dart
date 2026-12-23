import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:deye_hub/screens/home_screen.dart';
import 'package:deye_hub/screens/login_screen.dart';
import 'package:deye_hub/screens/device_detail_screen.dart';
import 'package:deye_hub/screens/settings_screen.dart';
import 'package:deye_hub/screens/about_screen.dart';
import 'package:deye_hub/utils/routes.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/device/:deviceId',
        builder: (context, state) => DeviceDetailScreen(
          deviceId: state.pathParameters['deviceId']!,
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutScreen(),
      ),
    ],
    initialLocation: '/',
    redirect: (context, state) {
      // TODO: Реализация проверки аутентификации
      return null;
    },
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}