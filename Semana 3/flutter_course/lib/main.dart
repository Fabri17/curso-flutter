import 'package:flutter/material.dart';
import 'package:flutter_course/constants/colors.dart';
import './config/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Curso Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        primaryColor: AppColors.primary,
        textTheme: TextTheme(
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.primary,
          ),
          bodySmall: TextStyle(fontSize: 14, color: AppColors.bodyText),
        ),
      ),
      routerConfig: router,
    );
  }
}
