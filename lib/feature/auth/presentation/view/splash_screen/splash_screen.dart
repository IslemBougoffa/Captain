import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:Captain/core/constants/app_imports.dart';
import 'package:Captain/core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      context.goNamed(Routes.welcomeScreen.name);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppTheme.backgroundColor, 
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor, 
        body: ResponsiveBuilder(
          builder: (context, sizingInformation) {

            final bool isTablet = sizingInformation.isTablet;
            final bool isDesktop = sizingInformation.isDesktop;

            final lottieSize = isDesktop
                ? 800.h
                : isTablet
                    ? 600.h
                    : 390.h;

            return Center(
              child: Padding(
                padding: EdgeInsets.all(38.0.r),
                child: Lottie.asset(
                  AppAssets.logoAnimation,
                  height: lottieSize,
                  width: lottieSize,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
