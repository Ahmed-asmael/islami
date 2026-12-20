import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';


import '../ models/radio_model.dart';

class RadioCard extends StatelessWidget {
  final RadioModel item;
  final VoidCallback onPlayPause;
  final VoidCallback onMuteToggle;

  const RadioCard({
    super.key,
    required this.item,
    required this.onPlayPause,
    required this.onMuteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      decoration: BoxDecoration(
        color: AppColors.primaryGold,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Opacity(
              opacity: 0.25,
              child: Image.asset(
                item.isPlaying ? AppAssets.soundWave : AppAssets.bottomMosque,
                width: double.infinity,
                height: 75,
                color: AppColors.black,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 40),
                      IconButton(
                        onPressed: onPlayPause,
                        icon: Icon(
                          item.isPlaying ? Icons.pause : Icons.play_arrow,
                          color: AppColors.black,
                          size: 38,
                        ),
                      ),
                      IconButton(
                        onPressed: onMuteToggle,
                        icon: Icon(
                          item.isMuted ? Icons.volume_off : Icons.volume_up,
                          color: AppColors.black,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}