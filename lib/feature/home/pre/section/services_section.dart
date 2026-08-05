import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';


class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  final List<Map<String, String>> _services = const [
    {
      'icon': '📱',
      'title': 'Flutter Development',
      'description': 'Building premium cross-platform applications with Flutter for iOS, Android, and Web.'
    },
    {
      'icon': '🔧',
      'title': 'Flutter Fixes',
      'description': 'Debugging and optimizing existing Flutter applications for better performance.'
    },
    {
      'icon': '🏪',
      'title': 'POS Systems',
      'description': 'Specialized in developing comprehensive Point of Sale solutions.'
    },
    {
      'icon': '🎨',
      'title': 'Figma to Flutter',
      'description': 'Converting Figma designs into pixel-perfect Flutter applications.'
    },
    {
      'icon': '🚀',
      'title': 'Feature Development',
      'description': 'Implementing new features and functionalities to enhance applications.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SectionHeader(
              title: 'SERVICES',
              subtitle: 'What I Offer',
            ),
            const SizedBox(height: 48),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getGridCount(),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: 1.2,
              ),
              itemCount: _services.length,
              itemBuilder: (context, index) {
                return _buildServiceCard(_services[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  int _getGridCount() {
    // This would use ResponsiveLayout in a real implementation
    return 3;
  }

  Widget _buildServiceCard(Map<String, String> service) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            service['icon'] ?? '📱',
            style: GoogleFonts.inter(fontSize: 40),
          ),
          const SizedBox(height: 16),
          Text(
            service['title'] ?? '',
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: ColorConstants.darkNavy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            service['description'] ?? '',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ColorConstants.secondaryNavy,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}