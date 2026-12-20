import 'package:islami_project/core/constants/app_assets.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });

  static const List<OnboardingModel> items = [
    OnboardingModel(
      image: AppAssets.onboarding1,
      title: 'Welcome To Islami App',
      description: '',
    ),
    OnboardingModel(
      image: AppAssets.onboarding2,
      title: 'Welcome To Islami',
      description: 'We Are Very Excited To Have You In Our Community',
    ),
    OnboardingModel(
      image: AppAssets.onboarding3,
      title: 'Reading the Quran',
      description: 'Read, and your Lord is the Most Generous',
    ),
    OnboardingModel(
      image: AppAssets.onboarding4,
      title: 'Bearish',
      description: 'Praise the name of your Lord, the Most High',
    ),
    OnboardingModel(
      image: AppAssets.onboarding5,
      title: 'Holy Quran Radio',
      description:
      'You can listen to the Holy Quran Radio through the application for free and easily',
    ),
  ];
}