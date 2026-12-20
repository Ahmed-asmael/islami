import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/core/constants/quran_data.dart';
import 'package:islami_project/core/routes/app_routes.dart';
import 'package:islami_project/features/quran/models/sura_model.dart';
import 'package:islami_project/features/quran/widgets/most_recently_card.dart';
import 'package:islami_project/features/quran/widgets/sura_list_tile.dart';

import '../../core/ widgets/custom_bg_wrapper.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  String _searchQuery = '';
  final List<SuraModel> _mostRecently = [
    QuranData.suras.last,
    QuranData.suras.first,
  ];

  void _openSura(SuraModel sura) {
    setState(() {
      _mostRecently.removeWhere((item) => item.index == sura.index);
      _mostRecently.insert(0, sura);
    });
    Navigator.pushNamed(context, AppRoutes.suraDetails, arguments: sura);
  }

  @override
  Widget build(BuildContext context) {
    final filteredSuras = QuranData.suras.where((sura) {
      final q = _searchQuery.trim().toLowerCase();
      return sura.nameEn.toLowerCase().contains(q) || sura.nameAr.contains(q);
    }).toList();

    return CustomBgWrapper(
      backgroundImage: AppAssets.quranBg,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            TextField(
              style: const TextStyle(color: AppColors.white),
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.black70,
                hintText: 'Sura Name',
                hintStyle: const TextStyle(
                  color: AppColors.white,
                  fontWeight: FontWeight.w600,
                ),
                prefixIcon: const Padding(
                  padding: EdgeInsets.all(12),
                  child: ImageIcon(
                    AssetImage(AppAssets.icQuran),
                    color: AppColors.primaryGold,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.primaryGold),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: AppColors.primaryGold,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (_searchQuery.isEmpty) ...[
              const Text(
                'Most Recently',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 145,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _mostRecently.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => MostRecentlyCard(
                    sura: _mostRecently[index],
                    onTap: () => _openSura(_mostRecently[index]),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Suras List',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
            ],
            Expanded(
              child: ListView.separated(
                itemCount: filteredSuras.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Colors.white54,
                  indent: 40,
                  endIndent: 40,
                ),
                itemBuilder: (context, index) => SuraListTile(
                  sura: filteredSuras[index],
                  onTap: () => _openSura(filteredSuras[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}