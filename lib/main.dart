import 'package:e_commerce/routers/app_route.dart';
import 'package:e_commerce/screens/cart/cart_screen.dart';
import 'package:e_commerce/screens/home/home_screen.dart';
import 'package:e_commerce/screens/product_detail/product_detail_screen.dart';
import 'package:e_commerce/screens/splash/splash_screen.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-commerce',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: AppColors.blackColor),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.blackColor,
          selectionColor: AppColors.primaryColor.withValues(alpha: 0.3),
          selectionHandleColor: AppColors.blackColor
        )
      ),
      // initialRoute: AppRoute.splashScreen,
      // routes: AppRoute.routes,
      // onGenerateRoute: (settings) => AppRoute.generateRoute(settings: settings),
      home: HomeScreen(),
    );
  }
}

