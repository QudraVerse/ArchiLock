import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:archilock/src/pages/onboading_screens/onboarding_screen1.dart';
import 'package:archilock/src/styles/themes/Typography.dart';
import 'package:archilock/src/styles/themes/colors.dart';
import 'package:easy_localization/easy_localization.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 4));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen1()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text.rich(
              TextSpan(
                style: AppTypography.head1,
                children: [
                  TextSpan(text: 'ARCH'.tr(), style: AppTypography.heading1),
                  TextSpan(text: 'I'.tr(), style: AppTypography.highlightedText),
                  TextSpan(text: 'LOCK'.tr(), style: AppTypography.heading1),
                ],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Text(
                "Store with confidence Archive to perfection Your data always within reach.".tr(),
                style: AppTypography.subtitle,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 42.h),
            const CupertinoActivityIndicator(),
          ],
        ),
      ),
    );
  }
}
