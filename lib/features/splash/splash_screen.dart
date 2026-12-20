import 'dart:async';
import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/core/routes/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppAssets.splashBg, fit: BoxFit.cover),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: Image.asset(
              AppAssets.headerMosque,
              height: 140,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            top: 0,
            right: 16,
            child: Image.asset(AppAssets.lantern, height: 220),
          ),
          Positioned(
            top: 190,
            left: 0,
            child: Image.asset(AppAssets.splashGlow, height: 150),
          ),
          Positioned(
            bottom: 90,
            right: 0,
            child: RotatedBox(
              quarterTurns: 2,
              child: Image.asset(AppAssets.splashGlow, height: 150),
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(AppAssets.islamiLogo, width: 160),
                const SizedBox(height: 12),
                Image.asset(AppAssets.islamiText, width: 130),
              ],
            ),
          ),
          Positioned(
            bottom: 28,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Image.asset(AppAssets.routeLogo, height: 55),
                const SizedBox(height: 6),
                const Text(
                  'Supervised by Mohamed Nabil',
                  style: TextStyle(
                    color: AppColors.primaryGold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}