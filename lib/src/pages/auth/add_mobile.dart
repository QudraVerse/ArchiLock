import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../components/primary_button.dart';
import '../../components/secondary_button.dart';
import '../../styles/themes/colors.dart';
import '../../styles/themes/typography.dart';
import '../../services/api_service.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../utils/images_assets.dart';

class AddMobileNumberPage extends StatefulWidget {
  const AddMobileNumberPage({Key? key}) : super(key: key);

  @override
  _AddMobileNumberPageState createState() => _AddMobileNumberPageState();
}

final ApiService apiService = ApiService();

class _AddMobileNumberPageState extends State<AddMobileNumberPage> {
  String? _selectedCountryCode;
  final TextEditingController phoneNumberController = TextEditingController();
  int lengthNumber = 9;
  bool _isPhoneValid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Column(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.25,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Image.asset(
                      ImagesAsset.logopng,
                      width: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'ARCHILOCK'.tr(),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.light,
                    ),
                  ),
                ],
              ),
            ),
          ),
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
                    Text.rich(
                      TextSpan(
                        text: 'ADD'.tr(),
                        style: AppTypography.heading1,
                        children: [
                          TextSpan(
                            text: 'MOBILE_NUMBER'.tr(),
                            style: AppTypography.heading1.copyWith(
                              color: AppColors.accent,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'WE_ONLY_USE'.tr(),
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.darkGray,
                      ),
                    ),
                    const SizedBox(height: 32),
                    IntlPhoneField(
                      decoration: InputDecoration(
                        labelText: 'PHONE_NUMBER'.tr(),
                        border: OutlineInputBorder(
                          borderSide:
                          const BorderSide(color: AppColors.dark, width: 2.0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                          const BorderSide(color: AppColors.dark, width: 2.0),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.all(16.0),
                      ),
                      initialCountryCode: 'MA',
                      onChanged: (phone) {
                        setState(() {
                          phoneNumberController.text = phone.number;
                          _isPhoneValid = lengthNumber == phone.number.length;
                          _selectedCountryCode = phone.countryCode;
                        });
                      },
                      onCountryChanged: (country) {
                        setState(() {
                          lengthNumber = country.maxLength;
                        });
                      },
                    ),
                    const SizedBox(height: 38),
                    Text(
                      "WE_NEVER_SHARE".tr(),
                      style: AppTypography.miniscule,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton(
                            text: 'PREVIOUS'.tr(),
                            onPressed: () {
                              Navigator.pushReplacementNamed(context, '/register');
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
                              final phoneNumber = phoneNumberController.text;

                              if (_isPhoneValid &&
                                  _selectedCountryCode != null &&
                                  _selectedCountryCode!.isNotEmpty &&
                                  phoneNumber.isNotEmpty) {
                                try {
                                  final response = await apiService.updatePhoneNumber(
                                      _selectedCountryCode!, phoneNumber);
                                  if (response.statusCode == 200) {
                                    Navigator.pushNamed(context, '/accountType', arguments: {
                                      'countryCode': _selectedCountryCode,
                                      'phoneNumber': phoneNumber,
                                    });
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Error_updating_phone_number'.tr()),
                                      ),
                                    );
                                  }
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Error_occurred_updating_phone'.tr()),
                                    ),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Please_enter_valid_phone_and_select_country'
                                            .tr()),
                                  ),
                                );
                              }
                            },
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
