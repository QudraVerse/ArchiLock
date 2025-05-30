import 'package:flutter/material.dart';
import 'csv_localization.dart';

class CsvLocalizationDelegate extends LocalizationsDelegate<Map<String, Map<String, String>>> {
  const CsvLocalizationDelegate();

  @override
  bool isSupported(Locale locale) {
    // Ensure that supported languages match the language codes in your CSV file.
    return ['en', 'fr', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<Map<String, Map<String, String>>> load(Locale locale) async {
    // Load localization data based on the language code
    String filePath = 'assets/localization.csv'; // Path to your CSV file
    return await CsvLocalization.loadCsv(filePath);
  }

  @override
  bool shouldReload(CsvLocalizationDelegate old) => false;
}
