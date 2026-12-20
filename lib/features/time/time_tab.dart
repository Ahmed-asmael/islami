import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import ' models/prayer_time_model.dart';
import ' widgets/azkar_card.dart';
import ' widgets/prayer_time_card.dart';
import '../../core/ widgets/custom_bg_wrapper.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  bool _isMuted = false;

  @override
  Widget build(BuildContext context) {
    return CustomBgWrapper(
      backgroundImage: AppAssets.timeBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: AppColors.darkBrown,
                borderRadius: BorderRadius.circular(32),
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 14, left: 20),
                          child: Text(
                            '16 Jul,\n2024',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 10,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryGold,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(24),
                          ),
                        ),
                        child: const Column(
                          children: [
                            Text(
                              'Pray Time',
                              style: TextStyle(
                                color: AppColors.black70,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Tuesday',
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: 14, right: 20),
                          child: Text(
                            '09 Muh,\n1446',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGold,
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 135,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            itemCount: PrayerTimeModel.prayers.length,
                            itemBuilder: (context, index) => PrayerTimeCard(
                              prayer: PrayerTimeModel.prayers[index],
                              isHighlighted: index == 2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              const SizedBox(width: 28),
                              const Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    text: 'Next Pray - ',
                                    style: TextStyle(
                                      color: AppColors.black70,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: '02:32',
                                        style: TextStyle(color: AppColors.black),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              GestureDetector(
                                onTap: () =>
                                    setState(() => _isMuted = !_isMuted),
                                child: Icon(
                                  _isMuted
                                      ? Icons.volume_off
                                      : Icons.volume_up,
                                  color: AppColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Azkar',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: AzkarCard(
                        title: 'Evening Azkar',
                        imagePath: AppAssets.eveningAzkar,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: AzkarCard(
                        title: 'Morning Azkar',
                        imagePath: AppAssets.morningAzkar,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}