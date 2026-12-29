import 'package:flutter/material.dart';
import 'app_colors.dart';

class LocaleScope extends InheritedWidget {
  final bool isArabic;
  final VoidCallback toggleLocale;

  const LocaleScope({
    super.key,
    required this.isArabic,
    required this.toggleLocale,
    required super.child,
  });

  static LocaleScope of(BuildContext context) {
    final result = context.dependOnInheritedWidgetOfExactType<LocaleScope>();
    assert(result != null, 'No LocaleScope found in context');
    return result!;
  }

  static bool isAr(BuildContext context) => of(context).isArabic;

  @override
  bool updateShouldNotify(LocaleScope oldWidget) =>
      isArabic != oldWidget.isArabic;
}

class AppTextStyles {
  AppTextStyles._();

  static TextStyle font(
    BuildContext context, {
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    Color color = ColorConstants.textWhite,
    double? height,
    double? letterSpacing,
  }) {
    final isAr = LocaleScope.isAr(context);
    return TextStyle(
      fontFamily: 'Dubai',
      fontSize: isAr ? fontSize + 1.0 : fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: isAr ? null : letterSpacing,
    );
  }

  static TextStyle latin({
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w600,
    Color color = ColorConstants.textWhite,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'Dubai',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}
