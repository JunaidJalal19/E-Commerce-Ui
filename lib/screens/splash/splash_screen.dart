import 'dart:async';
import 'dart:math' as math;

import 'package:e_commerce/routers/app_route.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  bool _isChildWidgetAnimate = false;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);

    const containerSize = 160.0;

    final scaleFactor =
        math.sqrt(
          screenSize.width * screenSize.width +
              screenSize.height * screenSize.height,
        ) /
        containerSize;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: Center(
        child: Stack(
          alignment: .center,
          children: [
            Container(
              width: containerSize,
              height: containerSize,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
            ).animate(
              target: _isChildWidgetAnimate ? 0 : 1,
              onComplete: (_) {
                Timer(Duration(milliseconds: 500), (){
                  Navigator.pushReplacementNamed(context, AppRoute.loginScreen);
                });
              }
            ).scaleXY(
              delay: 500.ms,
              end: scaleFactor,
              duration: 300.ms
            ),

            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: SvgPicture.asset(
                "assets/svgs/logo.svg",
                width: 100,
                height: 100,
                colorFilter: ColorFilter.mode(
                  AppColors.whiteColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ).animate(onComplete: (controller) {
          _isChildWidgetAnimate = true;
        }).fadeIn(duration: 300.ms).slideY(begin: 1, end: 0, duration: 300.ms),
      ),
    );
  }
}
