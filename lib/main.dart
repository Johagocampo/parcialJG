import 'package:flutter/material.dart';
import 'config/theme/app_theme.dart';
import 'presentation/screen/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CounterJG',

      /// TEMA
      theme: AppTheme(selectedColor: 3).theme(),

      /// PANTALLA INICIAL
      home: const Homescreen(),
    );
  }
}
