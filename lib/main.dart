import 'package:flutter/material.dart';
import 'core/constans/app_constants.dart';
import 'core/theme/app_colors.dart';
import 'core/theme/app_text_styles.dart';
import 'feature/home/pre/page/home_page.dart';

void main() {
  runApp(const AhmedTarekPortfolio());
}

class AhmedTarekPortfolio extends StatefulWidget {
  const AhmedTarekPortfolio({super.key});

  @override
  State<AhmedTarekPortfolio> createState() => _AhmedTarekPortfolioState();
}

class _AhmedTarekPortfolioState extends State<AhmedTarekPortfolio> {
  // Default to English like original personal portfolio, with 1-click Arabic toggle
  bool _isArabic = false;

  void _toggleLocale() {
    setState(() => _isArabic = !_isArabic);
  }

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      isArabic: _isArabic,
      toggleLocale: _toggleLocale,
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: ColorConstants.background,
          primaryColor: ColorConstants.primary,
          colorScheme: const ColorScheme.dark(
            primary: ColorConstants.primary,
            secondary: ColorConstants.lightBlue,
            surface: ColorConstants.surface,
          ),
          useMaterial3: true,
        ),
        builder: (context, child) {
          return Directionality(
            textDirection: _isArabic ? TextDirection.rtl : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const HomePage(),
      ),
    );
  }
}
