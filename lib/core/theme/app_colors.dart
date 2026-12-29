import 'package:flutter/material.dart';

class ColorConstants {
  // MODU Official Brand Palette — Midnight Navy, Electric Cyan & Emerald
  static const Color darkNavy = Color(0xFF03091A);
  static const Color secondaryNavy = Color(0xFF0B1530);
  static const Color cardSurface = Color(0xFF0F1D3A);
  static const Color cardSurfaceAlt = Color(0xFF132447);

  static const Color primary = Color(0xFF2563EB);
  static const Color primaryHover = Color(0xFF1D4ED8);
  static const Color lightBlue = Color(0xFF38BDF8);
  static const Color emerald = Color(0xFF34D399);
  static const Color amber = Color(0xFFFBBF24);

  static const Color background = Color(0xFF03091A);
  static const Color surface = Color(0xFF0C1733);
  static const Color textWhite = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color textGray = Color(0xFF94A3B8);

  static const Color border = Color(0xFF1E3A5F);
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFF43F5E);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2563EB), Color(0xFF0EA5E9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFF38BDF8), Color(0xFF34D399)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF091B42), Color(0xFF05112B), Color(0xFF03091A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF112142), Color(0xFF0A152C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
