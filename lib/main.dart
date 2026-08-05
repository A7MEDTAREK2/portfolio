import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/theme/app_theme.dart';
import 'feature/home/pre/page/home_page.dart';

void main() {
  runApp(const AhmedTarekPortfolio());
}

class AhmedTarekPortfolio extends StatelessWidget {
  const AhmedTarekPortfolio({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ahmed Tarek - Flutter Developer',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}