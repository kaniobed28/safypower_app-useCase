import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:safypower_app/app_home.dart';
import 'package:safypower_app/authentication/views/login.dart';
import 'package:safypower_app/main-board/views/main.dart';
import 'package:safypower_app/maps/views/main.dart';
import 'package:safypower_app/theme/theme_constants.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  GetMaterialApp(
      theme: lightTheme,
      home: const MapScreen(),
    );
  }
}

