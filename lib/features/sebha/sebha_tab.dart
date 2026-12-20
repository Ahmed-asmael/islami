import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import '../../core/ widgets/custom_bg_wrapper.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int _counter = 0;
  int _azkarIndex = 0;
  double _turns = 0;

  final List<String> _azkar = [
    'سبحان الله',
    'الحمد لله',
    'الله أكبر',
  ];

  void _onSebhaTap() {
    setState(() {
      _counter++;
      _turns += 1 / 33;
      if (_counter == 33) {
        _counter = 0;
        _azkarIndex = (_azkarIndex + 1) % _azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomBgWrapper(
      backgroundImage: AppAssets.sebhaBg,
      child: Column(
        children: [
          const SizedBox(height: 16),
          const Text(
            'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: _onSebhaTap,
            child: Column(
              children: [
                Image.asset(AppAssets.sebhaHead, height: 75),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedRotation(
                      turns: _turns,
                      duration: const Duration(milliseconds: 250),
                      child: Image.asset(
                        AppAssets.sebhaBody,
                        width: 310,
                        height: 310,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _azkar[_azkarIndex],
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '$_counter',
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}