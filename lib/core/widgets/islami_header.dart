import 'package:flutter/material.dart';
import 'package:islami_project/core/constants/app_assets.dart';

class IslamiHeader extends StatelessWidget {
  const IslamiHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            AppAssets.headerMosque,
            width: 260,
            fit: BoxFit.contain,
          ),
          Positioned(
            bottom: 8,
            child: Image.asset(
              AppAssets.islamiText,
              height: 55,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}