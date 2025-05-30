import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../components/input_field.dart';
import '../../components/primary_button.dart';
import '../../components/secondary_button.dart';
import '../../styles/themes/colors.dart';
import '../../styles/themes/Typography.dart';
import '../../utils/images_assets.dart';
import '../../services/api_service.dart';
import 'dart:convert';


class ForgotPasswordPage extends StatelessWidget {
  final TextEditingController emailOrPhoneController = TextEditingController();

  ForgotPasswordPage({super.key});

  void _openContactSupport() async {
    final uri = Uri.parse('https://wa.me/212694615342?text=Bonjour,%20ARCHILOCK%20support%20team.');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $uri';
    }
  }

  void _showValidationPopup(BuildContext context, String emailOrPhone) {
    final codeController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('CODE_VALIDATION'.tr()),
          content: TextField(
            controller: codeController,
            decoration: InputDecoration(
              labelText: 'ENTER_CODE'.tr(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('CANCEL'.tr()),
            ),
            TextButton(
              onPressed: () async {
                final code = codeController.text.trim();

                if (code.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('CODE_REQUIRED'.tr())),
                  );
                  return;
                }

                // 🔒 Validate the code
                final isValid = await ApiService().validateCode(emailOrPhone, code);

                if (isValid) {
                  Navigator.pop(context); // close popup

                  // ✅ Now call forgetpassword
                  final response = await ApiService().forgetpassword(emailOrPhone);
                  if (response.statusCode == 201) {
                    ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text('PASSWORD_SENT_SUCCESS'.tr())),
                    );

                    // Navigate to the experience page
                    Navigator.pushReplacementNamed(context, '/login');
                  } else {
                    final message = jsonDecode(response.body)['message'] ?? 'UNKNOWN_ERROR'.tr();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
                  }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('INVALID_CODE'.tr())),
                  );
                }
              },
              child: Text('CONFIRM'.tr()),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          // Header with logo (dark section)
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.20,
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
                  const SizedBox(height: 16),

                ],
              ),
            ),
          ),

          // Light section with form
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.light,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(48),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text.rich(
                      TextSpan(
                        text: 'MOT_DE_PASSE'.tr(),
                        style: AppTypography.heading1,
                        children: [
                          TextSpan(
                            text: 'OUBLIE'.tr(),
                            style: AppTypography.heading1.copyWith(
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'ENTER_EMAIL_PHONE'.tr(),
                      style: const TextStyle(
                        fontSize: 16,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Input field
                    InputField(
                      labelText: 'EMAIL_PHONE'.tr(),
                      controller: emailOrPhoneController,
                      borderColor: AppColors.dark,
                    ),
                    const SizedBox(height: 32),

                    // Contact support (right aligned)
                    Align(
                      alignment: Alignment.centerRight,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: _openContactSupport,
                          child: Padding(
                            padding: EdgeInsets.all(4),
                            child: Text(
                              'CONTACT_SUPPORT'.tr(),
                              style: const TextStyle(
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                                fontWeight: FontWeight.normal,
                                color: AppColors.gray,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Buttons
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            text: 'PREVIOUS'.tr(),
                            onPressed: () {
                              Navigator.pushNamed(context, '/login');
                            },
                            textStyle: const TextStyle(
                              fontSize: 20,
                              color: AppColors.dark,
                              fontWeight: FontWeight.bold,
                            ),
                            borderRadius: 10.0,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: PrimaryButton(
                            text: 'NEXT'.tr(),
                            onPressed: () async {
                              final emailOrPhone = emailOrPhoneController.text.trim();

                              if (emailOrPhone.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('EMAIL_REQUIRED'.tr())),
                                );
                                return;
                              }

                              try {
                                final response = await ApiService().sendCode(emailOrPhone); // Send code to user

                                if (response.statusCode == 200) {
                                  print('Code sent successfully');
                                  Future.microtask(() => _showValidationPopup(context, emailOrPhone));
                                }
                                else {
                                  final message = jsonDecode(response.body)['message'] ?? 'UNKNOWN_ERROR'.tr();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(message)),
                                  );
                                }
                              } catch (e) {
                                print('Error: $e'); // Debugging line
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('REQUEST_FAILED'.tr())),
                                );
                              }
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
                    const SizedBox(height: 24),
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
