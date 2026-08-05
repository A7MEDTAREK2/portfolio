import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  final List<Map<String, String>> _techStack = const [
    {
      'icon': '💙',
      'title': 'Flutter',
      'description': 'Cross-platform Mobile, Desktop & Web Applications',
    },
    {
      'icon': '🎯',
      'title': 'Dart',
      'description': 'Modern Programming Language',
    },
    {
      'icon': '🧩',
      'title': 'BLoC / Cubit',
      'description': 'Scalable State Management',
    },
    {
      'icon': '🏗️',
      'title': 'Clean Architecture',
      'description': 'Maintainable Project Structure',
    },
    {
      'icon': '💾',
      'title': 'SQLite',
      'description': 'Offline Local Database',
    },
    {
      'icon': '🌐',
      'title': 'REST APIs',
      'description': 'Dio • JSON • Authentication',
    },
    {
      'icon': '🖥️',
      'title': 'Windows',
      'description': 'Desktop POS Applications',
    },
    {
      'icon': '🤖',
      'title': 'Android',
      'description': 'Native-like Flutter Apps',
    },
    {
      'icon': '🔧',
      'title': 'Git & GitHub',
      'description': 'Version Control',
    },
    {
      'icon': '🎨',
      'title': 'Figma',
      'description': 'UI Implementation',
    },
    {
      'icon': '🛠️',
      'title': 'Photoshop',
      'description': 'Graphics & Assets',
    },
    {
      'icon': '⚡',
      'title': 'Performance',
      'description': 'Optimization & Best Practices',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: ColorConstants.background,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              const SectionHeader(
                title: 'TECH STACK',
                subtitle: 'Technologies I Work With',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: _getGridCount(constraints.maxWidth),
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: .95,
                    ),
                    itemCount: _techStack.length,
                    itemBuilder: (context, index) {
                      // إضافة تأثير الأنيميشن لكل كارت بناءً على الـ Index الخاص به
                      return _buildTechCard(_techStack[index])
                          .animate()
                          .fadeIn(
                        duration: 400.ms,
                        delay: (index * 60).ms, // تأخير زمني بسيط يتسلسل مع ظهور الكروت
                      )
                          .slideY(
                        begin: 0.2, // حركة صعود خفيفة من الأسفل
                        end: 0,
                        duration: 400.ms,
                        delay: (index * 60).ms,
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // تحديد عدد الأعمدة حسب عرض الشاشة عشان الـ Responsiveness يشتغل صح
  int _getGridCount(double width) {
    if (width >= 1100) {
      return 4; // ديسبكتوب: 4 أعمدة
    } else if (width >= 768) {
      return 2; // تابلت: عمودين
    } else {
      return 1; // موبايل: عمود واحد
    }
  }

  Widget _buildTechCard(Map<String, String> tech) {
    return GlassCard(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              tech['icon'] ?? '📱',
              style: GoogleFonts.inter(fontSize: 48),
            ),
            const SizedBox(height: 10),
            Text(
              tech['title'] ?? '',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: ColorConstants.textWhite,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tech['description'] ?? '',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: ColorConstants.textGray,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}