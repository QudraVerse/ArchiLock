// File: lib/src/pages/home_page/widgets/app_bottom_bar.dart

import 'package:flutter/material.dart';
import 'package:archilock/src/styles/themes/colors.dart';


class AppBottomBar extends StatelessWidget {
  const AppBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(
        color: AppColors.accent,
        borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
      ),
      child: Center(
        child: Container(
          height: 60,
          margin: const EdgeInsets.symmetric(horizontal: 60),
          padding: const EdgeInsets.symmetric(horizontal: 30),
          decoration: BoxDecoration(
            color: AppColors.dark,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Icon(Icons.home, color: Colors.white),
              Icon(Icons.archive, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}