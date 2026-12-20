import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';

import ' models/radio_model.dart';
import ' widgets/radio_card.dart';
import '../../core/ widgets/custom_bg_wrapper.dart';

class RadioTab extends StatefulWidget {
  const RadioTab({super.key});

  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  bool _isRadioSelected = true;

  final List<RadioModel> _radios = [
    RadioModel(title: 'Radio Ibrahim Al-Akdar'),
    RadioModel(title: 'Radio Al-Qaria Yassen', isPlaying: true, isMuted: true),
    RadioModel(title: 'Radio Ahmed Al-trabulsi'),
    RadioModel(title: 'Radio Addokali Mohammad Alalim'),
  ];

  final List<RadioModel> _reciters = [
    RadioModel(title: 'Ibrahim Al-Akdar'),
    RadioModel(title: 'Akram Alalaqmi', isPlaying: true, isMuted: true),
    RadioModel(title: 'Majed Al-Enezi'),
    RadioModel(title: 'Malik shaibat Alhamed'),
  ];

  @override
  Widget build(BuildContext context) {
    final currentList = _isRadioSelected ? _radios : _reciters;

    return CustomBgWrapper(
      backgroundImage: AppAssets.radioBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: AppColors.black70,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _buildSegmentButton(
                      title: 'Radio',
                      selected: _isRadioSelected,
                      onTap: () => setState(() => _isRadioSelected = true),
                    ),
                  ),
                  Expanded(
                    child: _buildSegmentButton(
                      title: 'Reciters',
                      selected: !_isRadioSelected,
                      onTap: () => setState(() => _isRadioSelected = false),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: currentList.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final item = currentList[index];
                  return RadioCard(
                    item: item,
                    onPlayPause: () {
                      setState(() {
                        final nextState = !item.isPlaying;
                        for (final e in currentList) {
                          e.isPlaying = false;
                        }
                        item.isPlaying = nextState;
                      });
                    },
                    onMuteToggle: () {
                      setState(() => item.isMuted = !item.isMuted);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentButton({
    required String title,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryGold : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? AppColors.black : AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}