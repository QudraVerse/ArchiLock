// lib/src/pages/auth/forgot_password.dart

import 'package:flutter/material.dart';

import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';

import '../../components/primary_button.dart';
import '../../components/input_field.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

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
                            text: 'RÉINITIALISER ', // Default style text
                            style: AppTypography.heading1.copyWith(
                              color: AppColors.accent,
                              // Different color for "ARCHILOCK"
                            ), // Default style
                            children:  [
                              TextSpan(
                                text:
                                    'VOTRE MOT DE PASSE', // The word you want to style differently
                                style: AppTypography.heading1,
                              ),
                            ],
                          ),
                        ),
                        // SizedBox(height: 8),
                        const Text(
                          'Veillez à vous souvenir de votre mot de passe cette fois-ci.',
                          style: TextStyle(
                            height: 1,
                            fontSize: 16,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Second row with email input
                    const InputField(
                      labelText: 'Nouveau Mot de Passe',
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 16),

                    const InputField(
                      labelText: 'Confirmer Mot de Passe',
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 48),
                    // Fourth row with links

                    const Spacer(),
                    // Bottom button
                    Column(
                      children: [
                        PrimaryButton(
                          text: 'Changer Mot de Passe',
                          onPressed: () {
                            // Handle sign in
                          },
                          textStyle: const TextStyle(
                            fontSize: 20,
                            color: AppColors.light,
                            fontWeight: FontWeight.bold,
                          ),
                          borderRadius: 10.0, // Custom border radius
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
