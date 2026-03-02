import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/settings_screen.dart';

class AppRouter {
  static const String homeRoute = '/';
  static const String detailsRoute = '/details';
  static const String settingsRoute = '/settings';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
        
      case detailsRoute:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => DetailsScreen(data: args?['data'] ?? 'No data'),
        );
        
      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
        
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404: Сторінку не знайдено')),
          ),
        );
    }
  }
}