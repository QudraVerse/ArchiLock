import 'package:flutter/material.dart';
import 'dart:convert';

import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';
import '../../components/primary_button.dart';
import '../../components/input_field.dart';
import '../../services/api_service.dart'; // Update the path as necessary
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/svg.dart';
import 'package:archilock/src/utils/images_assets.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:convert';

import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';
import '../../components/primary_button.dart';
import '../../components/input_field.dart';
import '../../services/api_service.dart'; // Update the path as necessary
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:archilock/src/utils/helpers.dart'; // Import the helpers file

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();
  bool isCguAccepted = false; // Track if the checkbox is checked

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.dark,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.20,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: Image.asset(
                        ImagesAsset.logopng,
                        width: 150.w,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            Container(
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
                    Text.rich(
                      TextSpan(
                        text: 'BIENVENUE À'.tr(),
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
                      'Join_us'.tr(),
                      style: TextStyle(
                        height: 1,
                        fontSize: 16,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text(
                              "",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.dark,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.2,
                              child: DropdownButtonFormField<String>(
                                value: 'Mr',
                                items: const [
                                  DropdownMenuItem(
                                    value: 'Mr',
                                    child: Text('Mr'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'Mrs',
                                    child: Text('Mrs'),
                                  ),
                                ],
                                onChanged: (String? newValue) {},
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: const BorderSide(
                                      color: AppColors.dark,
                                      width: 2,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: InputField(
                            labelText: 'Nom et Prénom'.tr(),
                            controller: nameController,
                            borderColor: AppColors.dark,

                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      labelText: 'Courriel électronique'.tr(),
                      controller: emailController,
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      labelText: 'Mot de Passe'.tr(),
                      obscureText: true,
                      controller: passwordController,
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 16),
                    InputField(
                      labelText: 'Confirmer Mot de Passe'.tr(),
                      obscureText: true,
                      controller: confirmPasswordController,
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Checkbox(
                          value: isCguAccepted,
                          onChanged: (bool? newValue) {
                            setState(() {
                              isCguAccepted = newValue ?? false;
                            });
                          },
                        ),
                        Container(
                          width: 300.w,
                          child: GestureDetector(
                            onTap: () {
                              launch('https://ARCHILOCK.com/cgu');
                            },
                            child: Text(
                              'Jaccepte les Conditions Générales dUtilisation (CGU)'.tr(),
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 48),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      child:  Text(
                        'Vous avez déjà un compte ?'.tr(),
                        style: TextStyle(
                          decoration: TextDecoration.underline,
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: AppColors.gray,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    PrimaryButton(
                      text: "S'inscrire",
                       onPressed: () async {Navigator.pushReplacementNamed(context, '/Successful-registration');}
                    ),

                    // PrimaryButton(
                    //   text: "S'inscrire",
                    //   onPressed: () async {
                    //     // Check if CGU is accepted
                    //     if (!isCguAccepted) {
                    //       ScaffoldMessenger.of(context).showSnackBar(
                    //         const SnackBar(content: Text('Vous devez lire et accepter les Conditions Générales d\'Utilisation (CGU)')),
                    //       );
                    //       return; // Prevent submission
                    //     }
                    //
                    //     // Gather values from the controllers
                    //     String name = nameController.text;
                    //     String email = emailController.text;
                    //     String password = passwordController.text;
                    //     String confirmPassword = confirmPasswordController.text;
                    //
                    //     // Basic validation
                    //     if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
                    //       print('Please fill in all fields');
                    //       return;
                    //     }
                    //     if (password != confirmPassword) {
                    //       print('Passwords do not match');
                    //       return;
                    //     }
                    //
                    //     // Call the registerUser method
                    //     try {
                    //       final response = await apiService.registerUser(name, email, password);
                    //       print("status code : ${response.statusCode} ");
                    //       if (response.statusCode == 201) {
                    //         // User registered successfully
                    //         final responseData = jsonDecode(response.body);
                    //         print('User ID: ${responseData['userId']}');
                    //         Navigator.pushReplacementNamed(context, '/Successful-registration');
                    //       } else {
                    //         // Handle error response
                    //         final errorData = jsonDecode(response.body);
                    //         print('Error: ${errorData['message']}');
                    //         // Optionally, show a dialog or snackbar with error message
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           SnackBar(content: Text('Error: ${errorData['message']}')),
                    //         );
                    //       }
                    //     } catch (e) {
                    //       // Handle exceptions (like network errors)
                    //       print('Error: $e');
                    //       ScaffoldMessenger.of(context).showSnackBar(
                    //         SnackBar(content: Text('An error occurred. Please try again.')),
                    //       );
                    //     }
                    //   },
                    //   textStyle: const TextStyle(
                    //     fontSize: 20,
                    //     color: AppColors.light,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    //   borderRadius: 10.0,
                    // ),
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


