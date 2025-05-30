import 'dart:developer';

import 'package:csv/csv.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:csv/csv_settings_autodetection.dart';

import 'package:archilock/src/pages/loading/full_page_loading.dart';
import 'package:archilock/src/pages/onboading_screens/onboarding_screen2.dart';
import 'package:archilock/src/pages/splash/splash_screen.dart';
import 'package:archilock/src/utils/app_const.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import ScreenUtil
//auth
import 'src/pages/auth/sign_in.dart';
import 'src/pages/auth/register.dart';
import 'src/pages/auth/Successful_registration.dart';
import 'src/pages/auth/add_mobile.dart';
import 'src/pages/auth/forgot_password.dart';
import 'src/pages/auth/reset_password.dart';
import 'src/pages/auth/confirmation_mobileNumber.dart';
import 'src/pages/auth/confirmation_password.dart';
//home
import 'package:archilock/src/pages/home_page/home_screen.dart';

import 'src/styles/global.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  Map<String, dynamic> translations =
  await CsvAssetLoader().load('assets/localization.csv', Locale('fr'));
  print("Available keys: ${translations.keys.toList()}");
  runApp(EasyLocalization(
      supportedLocales: [Locale('en'), Locale('fr'), Locale('ar')],
      path: 'assets/localization.csv',
      fallbackLocale: Locale('en'),
      assetLoader: CsvAssetLoader(),
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Replace with your base design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppConst.appName,
          theme: appTheme, // Safe to use now
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,
          initialRoute: '/splash_screen',
          routes: {
            '/': (context) => const FullScreenLoading(),
            '/resetPassword': (context) => const ResetPasswordPage(),
            '/confirmMobileNumber': (context) => const ConfirmationMobilePage(),
            '/confirmPassword': (context) => const ConfirmationPasswordPage(),
            '/addMobilenumber': (context) => AddMobileNumberPage(),
            '/login': (context) => const SignInPage(),
            '/register': (context) => const RegisterPage(),
            '/forgot-password': (context) => ForgotPasswordPage(),
            '/Successful-registration': (context) => SuccessfulregistrationPage(),
            '/splash_screen': (context) => const SplashScreen(),
            '/loading_screen': (context) => const FullScreenLoading(
              paragraphText: "Please wait while we load your data...",
            ),
            '/onBoarding2': (context) => const OnboardingScreen2(),
            '/homeScreen': (context) => HomeScreen(),
          },
        );
      },
    );
  }
}

class CsvAssetLoader extends AssetLoader {
  CSVParser? csvParser;

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    if (csvParser == null) {
      log('EasyLocalization: Loading CSV file from $path');
      csvParser = CSVParser(await rootBundle.loadString(path));
    } else {
      log('EasyLocalization: Using cached CSV parser');
    }
    return csvParser!.getLanguageMap(locale.toString());
  }
}

class CSVParser {
  final String csvString;
  final List<List<dynamic>> lines;
  final String? fieldDelimiter;
  final String? eol;
  final bool useAutodetect;

  CSVParser(
      this.csvString, {
        this.fieldDelimiter,
        this.eol,
        this.useAutodetect = true,
      }) : lines = CsvToListConverter().convert(
    csvString,
    fieldDelimiter: fieldDelimiter,
    eol: eol,
    csvSettingsDetector:
    useAutodetect && fieldDelimiter == null && eol == null
        ? FirstOccurrenceSettingsDetector(
      fieldDelimiters: [',', ';', '\t'],
      textDelimiters: ['"', "'", '”'],
      textEndDelimiters: ['"', "'", '”'],
      eols: ['\r\n', '\n'],
    )
        : null,
  );

  List getLanguages() {
    return lines.first.sublist(1, lines.first.length);
  }

  Map<String, dynamic> getLanguageMap(String localeName) {
    final indexLocale = lines.first.indexOf(localeName);
    var translations = <String, dynamic>{};

    for (var i = 1; i < lines.length; i++) {
      final row = lines[i];
      if (row.length > indexLocale) {
        translations[row[0]] = row[indexLocale];
      } else {
        log('⚠️ Skipped malformed row: $row');
      }
    }
    return translations;
  }
}
