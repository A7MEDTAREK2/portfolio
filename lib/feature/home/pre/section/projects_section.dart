import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constans/app_constants.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';


class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final List<Map<String, dynamic>> _projects = const [
    {
      'title': 'Nova POS',
      'description': 'Complete Point of Sale system with inventory management, sales tracking, and analytics dashboard for retail businesses.',
      'technologies': ['Flutter', 'Firebase', 'Bloc'],
      'image': '🛒',
    },
    {
      'title': 'Task Manager Pro',
      'description': 'Advanced project management application with team collaboration, real-time updates, and progress tracking features.',
      'technologies': ['Flutter', 'SQLite', 'REST API'],
      'image': '📋',
    },
    {
      'title': 'Restaurant App',
      'description': 'Mobile restaurant ordering system with QR code menu, online payments, and real-time order status updates.',
      'technologies': ['Flutter', 'Firebase', 'Stripe'],
      'image': '🍽️',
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
              title: 'PROJECTS',
              subtitle: 'Featured Work',
            ),
            const SizedBox(height: 48),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: _getGridCount(),
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: 1.1,
              ),
              itemCount: _projects.length,
              itemBuilder: (context, index) {
                return _buildProjectCard(_projects[index]);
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

  Widget _buildProjectCard(Map<String, dynamic> project) {
    return GlassCard(
      padding: const EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 160,
            decoration: BoxDecoration(
              color: ColorConstants.lightBlue,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Center(
              child: Text(
                project['image'] ?? '📱',
                style: GoogleFonts.inter(fontSize: 64),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project['title'] ?? '',
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: ColorConstants.darkNavy,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  project['description'] ?? '',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorConstants.secondaryNavy,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (project['technologies'] as List<dynamic>).map((tech) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: ColorConstants.lightBlue,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        tech.toString(),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: ColorConstants.primary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildActionButton('Live Demo', Icons.open_in_new),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildActionButton('GitHub', Icons.code),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: ColorConstants.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: ColorConstants.primary,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: ColorConstants.primary,
            ),
          ),
        ],
      ),
    );
  }
}