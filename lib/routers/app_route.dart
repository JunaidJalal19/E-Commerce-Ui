import 'package:e_commerce/screens/auth/login_screen.dart';
import 'package:e_commerce/screens/auth/sign_up_screen.dart';
import 'package:e_commerce/screens/splash/splash_screen.dart';
import 'package:flutter/cupertino.dart';

class AppRoute {
  AppRoute._();

  static const String splashScreen = "/";
  static const String loginScreen = "/login";
  static const String signUpScreen = "/sing_up";
  static const String homeScreen = "/home";

  static final Map<String, WidgetBuilder> routes = {
    splashScreen: (context) => SplashScreen(),
    signUpScreen: (context) => SignUpScreen(),
  };

  static Route<dynamic>? generateRoute({required RouteSettings settings}) {
    switch(settings.name) {
      case loginScreen:
        return PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) {
            return LoginScreen();
          },

          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,

            );
          }
        );

      default:
        return null;
    }
  }

}
