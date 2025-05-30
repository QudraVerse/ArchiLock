import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart' show rootBundle;

class CsvLocalization {
  static Future<Map<String, Map<String, String>>> loadCsv(String path) async {
    final csvData = await rootBundle.loadString(path);
    List<List<dynamic>> csvList = const CsvToListConverter().convert(csvData);

    Map<String, Map<String, String>> localizedValues = {};

    List<String> languages = [];
    for (int i = 1; i < csvList[0].length; i++) {
      languages.add(csvList[0][i]);
    }

    for (int i = 1; i < csvList.length; i++) {
      String key = csvList[i][0];
      Map<String, String> translations = {};

      for (int j = 1; j < csvList[i].length; j++) {
        translations[languages[j - 1]] = csvList[i][j];
      }

      localizedValues[key] = translations;
    }

    return localizedValues;
  }
}
