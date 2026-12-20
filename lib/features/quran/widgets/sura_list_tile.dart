import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/features/quran/models/sura_model.dart';

class SuraListTile extends StatelessWidget {
  final SuraModel sura;
  final VoidCallback onTap;

  const SuraListTile({
    super.key,
    required this.sura,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  AppAssets.suraNumberFrame,
                  width: 48,
                  height: 48,
                ),
                Text(
                  '${sura.index}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.nameEn,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${sura.versesCount} Verses',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              sura.nameAr,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}