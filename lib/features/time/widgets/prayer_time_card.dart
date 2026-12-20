import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import '../ models/prayer_time_model.dart';

class PrayerTimeCard extends StatelessWidget {
  final PrayerTimeModel prayer;
  final bool isHighlighted;

  const PrayerTimeCard({
    super.key,
    required this.prayer,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: isHighlighted ? 105 : 88,
      margin: EdgeInsets.symmetric(
        horizontal: 5,
        vertical: isHighlighted ? 0 : 10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.black, Color(0xFFB19768)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            prayer.name,
            style: TextStyle(
              color: AppColors.white,
              fontSize: isHighlighted ? 16 : 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            prayer.time,
            style: TextStyle(
              color: AppColors.white,
              fontSize: isHighlighted ? 26 : 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            prayer.period,
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}