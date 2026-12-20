import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/features/hadith/models/hadith_model.dart';

class HadithDetailsScreen extends StatelessWidget {
  const HadithDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hadith = ModalRoute.of(context)!.settings.arguments as HadithModel;

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(title: Text('Hadith ${hadith.index}')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.cornerLeft, width: 75),
                Text(
                  hadith.title,
                  style: const TextStyle(
                    color: AppColors.primaryGold,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Image.asset(AppAssets.cornerRight, width: 75),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                hadith.content,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  color: AppColors.primaryGold,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  height: 1.85,
                ),
              ),
            ),
          ),
          Image.asset(
            AppAssets.bottomMosque,
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
        ],
      ),
    );
  }
}