import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_colors.dart';


import 'islami_header.dart';

class CustomBgWrapper extends StatelessWidget {
  final String backgroundImage;
  final Widget child;
  final bool showHeader;

  const CustomBgWrapper({
    super.key,
    required this.backgroundImage,
    required this.child,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.black.withOpacity(0.75),
              AppColors.black.withOpacity(0.95),
            ],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              if (showHeader) const IslamiHeader(),
              Expanded(child: child),
            ],
          ),
        ),
      ),
    );
  }
}