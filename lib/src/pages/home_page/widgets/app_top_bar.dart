// File: lib/src/pages/home_page/widgets/app_top_bar.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../utils/app_const.dart';
import 'package:archilock/src/styles/themes/colors.dart';


class AppTopBar extends StatelessWidget {
  const AppTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      color: AppColors.accent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.menu, color: Colors.white),
          SvgPicture.asset(
            'assets/icons/logo.svg',
            height: 30,
          ),
          Row(
            children: [
              Icon(Icons.notifications_none, color: Colors.white),
              const SizedBox(width: 16),
              Icon(Icons.person_outline, color: Colors.white),
            ],
          ),
        ],
      ),
    );
  }
}