enum AppRoute {
  splash,
  login,
  success,
  home,
}

extension AppRouteExtension on AppRoute {
  String get path {
    switch (this) {
      case AppRoute.splash:
        return '/splash';
      case AppRoute.login:
        return '/login';
      case AppRoute.home:
        return '/home';
      case AppRoute.success:
        return '/success';
    }
  }

  String get name {
    switch (this) {
      case AppRoute.splash:
        return 'Splash';
      case AppRoute.login:
        return 'Login';
      case AppRoute.home:
        return 'Home';
      case AppRoute.success:
        return 'Profile';
    }
  }
}
