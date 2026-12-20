import 'package:flutter/material.dart';
import 'package:islami_project/core/routes/app_routes.dart';
import 'package:islami_project/features/home/home_screen.dart';
import 'package:islami_project/features/onboarding/onboarding_screen.dart';
import 'package:islami_project/features/quran/sura_details_screen.dart';
import 'package:islami_project/features/splash/splash_screen.dart';

import 'core/ theme/app_theme.dart' show AppTheme;
import 'features/hadith/hadith_details_screen.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Islami',
      theme: AppTheme.darkTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.onboarding: (_) => const OnboardingScreen(),
        AppRoutes.home: (_) => const HomeScreen(),
        AppRoutes.suraDetails: (_) => const SuraDetailsScreen(),
        AppRoutes.hadithDetails: (_) => const HadithDetailsScreen(),
      },
    );
  }
}