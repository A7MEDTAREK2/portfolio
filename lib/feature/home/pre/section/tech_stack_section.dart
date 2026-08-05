import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';


class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  final List<Map<String, String>> _techStack = const [
    {'icon': '⚡', 'title': 'Flutter', 'description': 'Cross-platform mobile & web development'},
    {'icon': '🎯', 'title': 'Dart', 'description': 'Modern, optimized programming language'},
    {'icon': '🔥', 'title': 'Firebase', 'description': 'Backend services & real-time database'},
    {'icon': '💾', 'title': 'SQLite', 'description': 'Local database management'},
    {'icon': '🔄', 'title': 'Bloc', 'description': 'State management architecture'},
    {'icon': '🌐', 'title': 'REST API', 'description': 'API integration & networking'},
    {'icon': '📦', 'title': 'Git', 'description': 'Version control & collaboration'},
    {'icon': '🖥️', 'title': 'Windows Desktop', 'description': 'Desktop application development'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: ColorConstants.background,
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SectionHeader(
              title: 'TECH STACK',
              subtitle: 'Technologies I Work With',
            ),
            const SizedBox(height: 48),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getGridCount(),
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.2,
              ),
              itemCount: _techStack.length,
              itemBuilder: (context, index) {
                return _buildTechCard(_techStack[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  int _getGridCount() {
    // This would use ResponsiveLayout in a real implementation
    return 4;
  }

  Widget _buildTechCard(Map<String, String> tech) {
    return GlassCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            tech['icon'] ?? '📱',
            style: GoogleFonts.inter(fontSize: 40),
          ),
          const SizedBox(height: 12),
          Text(
            tech['title'] ?? '',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: ColorConstants.darkNavy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tech['description'] ?? '',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ColorConstants.secondaryNavy,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}