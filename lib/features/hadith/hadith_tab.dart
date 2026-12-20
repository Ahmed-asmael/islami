import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/quran_data.dart';
import 'package:islami_project/core/routes/app_routes.dart';
import 'package:islami_project/features/hadith/widgets/hadith_card.dart';

import '../../core/ widgets/custom_bg_wrapper.dart';

class HadithTab extends StatefulWidget {
  const HadithTab({super.key});

  @override
  State<HadithTab> createState() => _HadithTabState();
}

class _HadithTabState extends State<HadithTab> {
  final PageController _pageController = PageController(viewportFraction: 0.78);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomBgWrapper(
      backgroundImage: AppAssets.hadithBg,
      child: PageView.builder(
        controller: _pageController,
        itemCount: QuranData.hadiths.length,
        itemBuilder: (context, index) {
          final hadith = QuranData.hadiths[index];
          return HadithCard(
            hadith: hadith,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.hadithDetails,
                arguments: hadith,
              );
            },
          );
        },
      ),
    );
  }
}