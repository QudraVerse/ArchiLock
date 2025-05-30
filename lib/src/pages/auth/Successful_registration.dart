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

class SuccessfulregistrationPage extends StatelessWidget {
  final TextEditingController emailOrPhoneController = TextEditingController();

  SuccessfulregistrationPage({super.key});

  void _openContactSupport() async {
    final uri = Uri.parse('https://wa.me/212694615342?text=Bonjour,%20ARCHILOCK%20support%20team.');
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $uri';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          /// Header
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.22,
            child: Center(
              child: Image.asset(
                ImagesAsset.logopng,
                width: 150,
                fit: BoxFit.contain,
              ),
            ),
          ),

          /// Light section
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.light,
                borderRadius: BorderRadius.only(topRight: Radius.circular(48)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Title
                    Text(
                      'Inscription réussie !'.tr(),
                      style: AppTypography.heading1.copyWith(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    /// Subtitle 1
                    Text(
                      'Merci pour votre inscription.'.tr(),
                      style: TextStyle(
                        height: 1,
                        fontSize: 16,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 8),

                    /// Subtitle 2
                    Text(
                      'Veuillez patienter pendant que l’administrateur valide votre compte.'.tr(),
                      style: TextStyle(
                        height: 1,
                        fontSize: 16,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 80),

                    /// Centered Info
                    Center(
                      child: Text(
                        '🕒 Cela peut prendre quelques instants. Vous recevrez un e-mail dès que votre compte sera activé.'.tr(),
                        textAlign: TextAlign.center,
                        style: AppTypography.bodyLarge.copyWith(color: AppColors.accent),
                      ),
                    ),
                    const SizedBox(height: 32),

                    /// Support link
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: _openContactSupport,
                        child: Text(
                          'CONTACT_SUPPORT'.tr(),
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                            fontSize: 16,
                            color: AppColors.gray,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),

                    /// Return Button
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        child: PrimaryButton(
                          text: 'Retour à l’accueil'.tr(),
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/login');
                          },
                          textStyle: const TextStyle(
                            fontSize: 20,
                            color: AppColors.light,
                            fontWeight: FontWeight.bold,
                          ),
                          borderRadius: 10.0,
                        ),
                      ),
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
