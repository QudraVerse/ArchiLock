import 'package:flutter/material.dart';

class AppShadows {
  static const BoxShadow primaryShadow = BoxShadow(
    color: Color.fromARGB(85, 24, 25, 39),
    offset: Offset(0, 4),
    blurRadius: 8.0,
  );
  
  static const BoxShadow secondaryShadow = BoxShadow(
    color: Color.fromARGB(85, 24, 25, 39),
    offset: Offset(0, 2),
    blurRadius: 4.0,
  );
  // Add more shadow styles as needed
}
