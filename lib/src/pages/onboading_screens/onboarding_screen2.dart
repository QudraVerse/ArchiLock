import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:archilock/src/components/primary_button.dart';
import 'package:archilock/src/styles/themes/Typography.dart';
import 'package:archilock/src/styles/themes/colors.dart';
import 'package:archilock/src/utils/images_assets.dart';

import 'package:easy_localization/easy_localization.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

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
              height:
                  MediaQuery.sizeOf(context).height * 0.18, // Adjusted height
            ),

            // Image container
            Container(
              width: 180.w,
              height: 180.w,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(color: AppColors.dark, width: 4.w),
              ),
              child: Center(
                child: SvgPicture.asset(
                  ImagesAsset.onBoarding2, // Your SVG asset
                  semanticsLabel: 'Onboarding Image',
                  fit: BoxFit.fitWidth,
                  width: 200.w,
                ),
              ),
            ),
            SizedBox(height: 32.h),

            // Titre principal avec mots en surbrillance
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTypography.head1,
                children: [
                  TextSpan(text: 'discover'.tr()),
                  TextSpan(
                      text: 'Smart archiving'.tr(),
                      style: AppTypography.highlightedText),
                ],
              ),
            ),
            SizedBox(height: 12.h),

            // Sous-titre
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0.w),
              child: Text(
                "la_ou_l".tr(),
                style: AppTypography.subtitle,
                textAlign: TextAlign.center,
              ),
            ),

            Spacer(),

            // Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Précédent Button (Outlined)
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.dark, width: 2.w),
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("previous".tr(),
                        style: AppTypography.buttonText
                            .copyWith(color: AppColors.dark)),
                  ),
                ),
                SizedBox(width: 12.w),

                // Suivant Button (Filled)
                Expanded(
                  child: PrimaryButton(
                    text: "next".tr(),
                    textStyle: AppTypography.buttonText,
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
}
