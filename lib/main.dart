import 'package:flutter/material.dart';
import 'core/navigation/navigation_service.dart';
import 'core/routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ride App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E0E12),
        primaryColor: const Color(0xFFD7FC4A),
        cardColor: const Color(0xFF1A1A20),
        iconTheme: const IconThemeData(color: Color(0xFFBDBDBD)),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Color(0xFF9E9E9E)),
        ),
      ),
      navigatorKey: NavigationService().navigatorKey,
      initialRoute: AppRoute.splash.path,
      onGenerateRoute: _generateRoute,
    );
  }

  Route<dynamic> _generateRoute(RouteSettings settings) {
    final routeName = settings.name;

    // Convert route name to AppRoute enum
    AppRoute? route = _getRouteFromName(routeName ?? '');

    if (route == null) {
      return MaterialPageRoute(
        builder: (context) => const Scaffold(
          body: Center(
            child: Text('Route not found'),
          ),
        ),
        settings: settings,
      );
    }

    return MaterialPageRoute(
      builder: (context) => NavigationService().createScreen(route),
      settings: settings,
    );
  }

  AppRoute? _getRouteFromName(String routeName) {
    switch (routeName) {
      case '/splash':
        return AppRoute.splash;
      case '/login':
        return AppRoute.login;
      case '/success':
        return AppRoute.success;
      case '/home':
        return AppRoute.home;
      default:
        return null;
    }
  }
}
