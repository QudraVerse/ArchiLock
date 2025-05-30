import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';
import '../../components/primary_button.dart';
import '../../components/input_field.dart';
import 'package:archilock/src/utils/images_assets.dart';
import 'package:archilock/src/services/api_service.dart'; // Import your ApiService
import 'dart:convert';
import 'package:archilock/src/utils/helpers.dart'; // Import the helpers fil
import 'package:shared_preferences/shared_preferences.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  Future<void> _loginUser() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response = await ApiService().loginUser(
        emailController.text.trim(),
        passwordController.text,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        final int userId = int.parse(responseData['userId'].toString());

        // Save userId in SharedPreferences
        await UserIdSave(userId);

        final bool register = responseData['register'] == "1";
        final bool mobile = responseData['mobile'] == "1";
        final String? accountType = responseData['accountType'];
        final bool introduction = responseData['introduction'] == "1";
        final bool descriptionorgeneral = responseData['descriptionorgeneral'] == "1";
        final bool experienceormission = responseData['experienceormission'] == "1";
        final bool addPreferences = responseData['addPreferences'] == "1";
        final bool verification = responseData['verification'] == "1";

        // Set recruiter status
        setRecruiterStatus(accountType == 'recruiter');

        // Determine the navigation route based on user state
        String nextRoute = '/homeScreen'; // Default route

        if (!register) {
          nextRoute = '/register';
        } else if (!mobile) {
          nextRoute = '/addMobilenumber';
        } else if (!introduction) {
          nextRoute = accountType == 'candidat'
              ? '/candidat_introduction'
              : '/recruiter_introduction';
        } else if (!descriptionorgeneral) {
          nextRoute = accountType == 'candidat'
              ? '/candidat_description'
              : '/recruiter_general';
        } else if (!experienceormission) {
          nextRoute = accountType == 'candidat'
              ? '/candidat_experience'
              : '/recruiter_mission';
        } else if (!addPreferences) {
          nextRoute = accountType == 'candidat'
              ? '/candidat_experience/addPreferences'
              : '/recruiter_mission/addPreferences';
        } else if (!verification) {
          nextRoute = accountType == 'candidat'
              ? '/candidateVerification'
              : '/recruiter_verification';
        }

        print('Navigating to: $nextRoute');
        Navigator.pushNamed(context, nextRoute);
      } else {
        final responseData = jsonDecode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${responseData['error'] ?? response.body}'),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred: $e')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView( // Wrap the Column with SingleChildScrollView
        child: Column(
          children: [
            // Top 25% with a centered square and title
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.25,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Center(
                      child: Image.asset(
                        ImagesAsset.logopng,
                        width: 150,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // const Text(
                    //   'ARCHILOCK',
                    //   style: TextStyle(
                    //     fontSize: 28,
                    //     fontWeight: FontWeight.bold,
                    //     color: AppColors.light,
                    //   ),
                    // ),                                    x
                  ],
                ),
              ),
            ),
            // Bottom 75% with white background card
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.light,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(48),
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
                            text: 'WELCOME_TO'.tr(),
                            style: AppTypography.heading1,
                            children: [
                              TextSpan(
                                text: 'ARCHILOCK!'.tr(),
                                style: AppTypography.heading1.copyWith(
                                  color: AppColors.accent,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          'SIGN_IN_SUBTITLE'.tr(),
                          style: TextStyle(
                            height: 1,
                            fontSize: 16,
                            color: AppColors.darkGray,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                    // Email input
                    InputField(
                      labelText: 'EMAIL_PHONE'.tr(),
                      borderColor: AppColors.dark,
                      controller: emailController,
                    ),
                    const SizedBox(height: 16),
                    // Password input
                    InputField(
                      labelText: 'PASSWORD'.tr(),
                      obscureText: true,
                      borderColor: AppColors.dark,
                      controller: passwordController,
                    ),
                    const SizedBox(height: 48),
                    // Links
                    SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/forgot-password');
                            },
                            child: Text(
                              'FORGOT_PASSWORD'.tr(),
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: AppColors.gray,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/register');
                            },
                            child: Text(
                              'SIGN_UP_NOW'.tr(),
                              style: TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: AppColors.gray,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Login button
                    Column(
                      children: [
                        PrimaryButton(
                          text: isLoading ? 'LOGGING_IN'.tr() : 'LOG_IN'.tr(),
                          onPressed: () async {
                            Navigator.pushReplacementNamed(context, '/homeScreen');
                          },
                          textStyle: const TextStyle(
                            fontSize: 20,
                            color: AppColors.light,
                            fontWeight: FontWeight.bold,
                          ),
                          borderRadius: 10.0,
                        ),

                        // PrimaryButton(
                        //   text: isLoading ? 'LOGGING_IN'.tr() : 'LOG_IN'.tr(),
                        //   onPressed: _loginUser,
                        //   textStyle: const TextStyle(
                        //     fontSize: 20,
                        //     color: AppColors.light,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        //   borderRadius: 10.0,
                        // ),
                         // Padding after button
                      ],
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}