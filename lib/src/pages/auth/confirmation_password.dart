// lib/src/pages/auth/forgot_password.dart

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';

import '../../components/primary_button.dart';
import '../../components/secondary_button.dart';
import '../../components/input_field.dart';

class ConfirmationPasswordPage extends StatelessWidget {
  const ConfirmationPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Column(
        children: [
          // Top 25% with a centered square and title
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.25,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    color: AppColors.light,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ARCHILOCK',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.light,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom 75% with white background card
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.light,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(48),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // First row with title and subtitle
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: 'MOT DE PASSE ', // Default style text
                            style: AppTypography.heading1, // Default style
                            children: [
                              TextSpan(
                                text: 'OUBLIÉ?',
                                // The word you want to style differently
                                style: AppTypography.heading1.copyWith(
                                  color: AppColors.accent,
                                  // Different color for "ARCHILOCK"
                                ),
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(height: 8),
                        const Text(
                          'Saisissez le code que nous vous avons envoyé à **********@gmail.com pour réinitialiser votre mot de passe. Pas votre Courrier?',
                          style: TextStyle(
                            height: 1,
                            fontSize: 16,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),

                    InputField(
                      labelText: 'CONFIRMATION_CODE'.tr(),
                      obscureText: false,
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 48),
                    // Fourth row with links

                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Handle password forgotten
                            },
                            child: Text(
                              'DIDNT_GET_CODE'.tr(),
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: AppColors.gray,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                        ],
                      ),
                    ),

                    const Spacer(),
                    // Bottom button
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            text: 'PREVIOUS'.tr(),
                            onPressed: () {
                              // Handle Button 1 press
                            },
                            textStyle: const TextStyle(
                              fontSize: 20,
                              color: AppColors.dark,
                              fontWeight: FontWeight.bold,
                            ),
                            borderRadius: 10.0,
                          ),
                        ),
                        const SizedBox(width: 8), // Spacing between buttons
                        Expanded(
                          child: PrimaryButton(
                            text: 'NEXT'.tr(),
                            onPressed: () {
                              // Handle Button 2 press
                            },
                            textStyle: const TextStyle(
                              fontSize: 20,
                              color: AppColors.light,
                              fontWeight: FontWeight.bold,
                            ),
                            borderRadius: 10.0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
