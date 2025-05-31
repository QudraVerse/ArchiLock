import 'package:flutter/material.dart';
import 'widgets/app_top_bar.dart';
import 'widgets/app_bottom_bar.dart';
import 'package:archilock/src/styles/themes/colors.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.accent,
      body: Stack(
        children: [
          // Main body content with top bar
          Column(
            children: [
              const AppTopBar(),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(100),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Body content goes here"),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Bottom bar over the content
          const Positioned(
            left: 40,
            right: 40,
            bottom: -20,
            child: AppBottomBar(),
          ),
        ],
      ),
    );
  }
}
