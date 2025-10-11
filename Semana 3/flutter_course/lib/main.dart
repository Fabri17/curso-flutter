import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_course/constants/colors.dart';
import 'package:hive/hive.dart';
import './config/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //Inicializar Hive (base de datos local)
  var path = Directory.systemTemp.path;
  Hive.init(path);

  //Abrir una caja (tabla) en Hive
  await Hive.openBox('perritosBox');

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
