// main.dart
import 'package:flutter/material.dart';
import 'package:play_zone/features/stadiums/presentation/screens/stadium_list_screen.dart';
import 'package:play_zone/utils/constants/app_constants.dart';

void main() {
  runApp(const PlayZoneApp());
}

class PlayZoneApp extends StatelessWidget {
  const PlayZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'SF Pro Display',
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const StadiumListScreen(),
    );
  }
}
