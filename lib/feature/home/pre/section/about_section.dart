import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  final List<Map<String, String>> _timeline = const [
    {'year': '2019', 'title': 'Started Flutter Development'},
    {'year': '2020', 'title': 'First Commercial App'},
    {'year': '2021', 'title': 'POS Systems Specialist'},
    {'year': '2022', 'title': 'Senior Flutter Developer'},
    {'year': '2023', 'title': 'Cross-Platform Expert'},
    {'year': '2024', 'title': 'Tech Lead & Consultant'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      color: ColorConstants.background,
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: _buildAboutContent(),
            ),
            const SizedBox(width: 60),
            Expanded(
              flex: 4,
              child: _buildTimeline(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: 'ABOUT',
          subtitle: 'Who I Am',
          centered: false,
        ),
        const SizedBox(height: 24),
        Text(
          'I\'m Ahmed Tarek, a passionate Flutter Developer with 5+ years of experience building premium applications. I specialize in creating elegant, performant, and user-friendly mobile and web applications.',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: ColorConstants.secondaryNavy,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'My expertise lies in developing sophisticated POS systems, cross-platform solutions, and providing technical leadership to deliver exceptional software products.',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: ColorConstants.secondaryNavy,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _buildStatItem('5+', 'Years Experience'),
            const SizedBox(width: 40),
            _buildStatItem('50+', 'Projects Delivered'),
            const SizedBox(width: 40),
            _buildStatItem('30+', 'Happy Clients'),
          ],
        ),
      ],
    );
  }

  Widget _buildStatItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: GoogleFonts.inter(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: ColorConstants.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: ColorConstants.secondaryNavy,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeline() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Career Timeline',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: ColorConstants.darkNavy,
            ),
          ),
          const SizedBox(height: 24),
          ..._timeline.map((item) => _buildTimelineItem(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(Map<String, String> item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: ColorConstants.primary,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: ColorConstants.lightBlue,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              item['year'] ?? '',
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: ColorConstants.primary,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              item['title'] ?? '',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: ColorConstants.darkNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}