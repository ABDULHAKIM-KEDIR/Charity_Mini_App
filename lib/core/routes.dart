import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/welcome_screen.dart';
import '../features/main/main_screen.dart';
import '../features/admin/admin_dashboard.dart';
import '../features/auth/register_screen.dart';
import '../features/donation/donate_screen.dart';

class Routes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String home = '/home';
  static const String signup = '/signup';
  static const String admin = '/admin';
  static const String donate = '/donate';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case home:
       
        return MaterialPageRoute(builder: (_) => const MainScreen());

      case signup:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case admin:
        return MaterialPageRoute(builder: (_) => const AdminDashboard());

      case donate:
        
        final args = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => DonateScreen(campaignId: args),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
