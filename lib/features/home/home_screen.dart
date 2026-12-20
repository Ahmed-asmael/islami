import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';
import 'package:islami_project/core/constants/app_colors.dart';
import 'package:islami_project/features/hadith/hadith_tab.dart';
import 'package:islami_project/features/quran/quran_tab.dart';
import 'package:islami_project/features/radio/radio_tab.dart';
import 'package:islami_project/features/time/time_tab.dart';

import '../ sebha/sebha_tab.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = const [
    QuranTab(),
    HadithTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];

  Widget _buildNavIcon(String assetPath, int index) {
    final bool isSelected = _selectedIndex == index;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.black60 : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ImageIcon(
        AssetImage(assetPath),
        size: 24,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: _buildNavIcon(AppAssets.icQuran, 0),
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(AppAssets.icHadith, 1),
            label: 'Hadith',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(AppAssets.icSebha, 2),
            label: 'Sebha',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(AppAssets.icRadio, 3),
            label: 'Radio',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(AppAssets.icTime, 4),
            label: 'Time',
          ),
        ],
      ),
    );
  }
}