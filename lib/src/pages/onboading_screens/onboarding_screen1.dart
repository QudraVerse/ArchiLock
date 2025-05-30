import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:archilock/src/components/primary_button.dart';
import 'package:archilock/src/styles/themes/Typography.dart';
import 'package:archilock/src/styles/themes/colors.dart';
import 'package:archilock/src/utils/app_const.dart';
import 'package:archilock/src/utils/images_assets.dart';
import 'package:easy_localization/easy_localization.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.22,
            ),
            Container(
              width: 160.w,
              height: 160.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: AppColors.dark, width: 4.w),
              ),
              child: Center(
                child: Image.asset(
                  ImagesAsset.logopng,
                  width: 130.w,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            SizedBox(height: 32.h),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTypography.head1,
                children: [
                  TextSpan(text: 'BIENVENUE SUR'.tr()),
                  TextSpan(
                      text: " ${AppConst.appName}",
                      style: AppTypography.highlightedText),
                ],
              ),
            ),
            SizedBox(height: 12.h),

            // Sous-titre
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 80.0.w),
              child: Text(
                "la_ou_l".tr(),
                style: AppTypography.subtitle,
                textAlign: TextAlign.center,
              ),
            ),

            Spacer(),

            PrimaryButton(
              text: "Commencer".tr(),
              textStyle: AppTypography.buttonText,
              onPressed: () {
                Navigator.pushNamed(context, '/onBoarding2');
              },
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
