import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/features/quran/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  bool _isCardMode = false;
  int? _selectedVerseIndex;

  @override
  Widget build(BuildContext context) {
    final sura = ModalRoute.of(context)!.settings.arguments as SuraModel;

    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: Text(sura.nameEn),
        actions: [
          IconButton(
            tooltip: 'Switch View',
            onPressed: () => setState(() => _isCardMode = !_isCardMode),
            icon: Icon(
              _isCardMode ? Icons.menu_book_rounded : Icons.view_agenda_outlined,
              color: AppColors.primaryGold,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(AppAssets.cornerLeft, width: 75),
                Text(
                  sura.nameAr,
                  style: const TextStyle(
                    color: AppColors.primaryGold,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Image.asset(AppAssets.cornerRight, width: 75),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _isCardMode
                ? ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: sura.verses.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final isSelected = _selectedVerseIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedVerseIndex = index),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primaryGold
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.primaryGold),
                    ),
                    child: Text(
                      '[${index + 1}] ${sura.verses[index]}',
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.black
                            : AppColors.primaryGold,
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        height: 1.6,
                      ),
                    ),
                  ),
                );
              },
            )
                : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                List.generate(
                  sura.verses.length,
                      (i) => '[${i + 1}] ${sura.verses[i]}',
                ).join(' '),
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  color: AppColors.primaryGold,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 2.0,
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