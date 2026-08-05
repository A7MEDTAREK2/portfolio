import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final List<Map<String, dynamic>> _projects = const [
    {
      'title': 'ModuPOS',
      'description':
      'A professional desktop Point of Sale (POS) system built with Flutter for restaurants, cafés, and retail businesses. It features inventory management, customer management, kitchen printing, barcode scanning, sales reports, REST API integration, and an offline-first architecture powered by SQLite.',
      'technologies': [
        'Flutter',
        'Bloc',
        'SQLite',
        'REST API',
        'Dio',
        'Windows Desktop',
      ],
      'image': 'assets/images/modu.png',
      'github': 'https://github.com/A7MEDTAREK2/pos',
    },
    {
      'title': 'Notito',
      'description':
      'A modern note-taking application built with Flutter and Firebase. It provides cloud synchronization, authentication, real-time data storage, responsive UI, and clean architecture for a seamless note management experience.',
      'technologies': [
        'Flutter',
        'Firebase',
        'Bloc',
        'Cloud Firestore',
        'Authentication',
      ],
      'image': 'assets/images/notito.png',
      'github': 'https://github.com/A7MEDTAREK2/notes_app',
    },
    {
      'title': 'Doctor Booking',
      'description':
      'A doctor appointment booking application with authentication, doctor browsing, appointment scheduling, REST API integration, responsive UI, and scalable state management using BLoC.',
      'technologies': [
        'Flutter',
        'Bloc',
        'REST API',
        'Dio',
        'Responsive UI',
      ],
      'image': 'assets/images/doc.png',
      'github': 'https://github.com/A7MEDTAREK2/docdoc',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    int crossAxisCount = 3;
    double childAspectRatio = 0.65; // ظبطنا النسبة لتكون أوسع وأكثر مرونة

    if (screenWidth < 768) {
      crossAxisCount = 1; // عمود واحد للموبايل
      childAspectRatio = 0.78;
    } else if (screenWidth < 1100) {
      crossAxisCount = 2; // عمودين للتابلت
      childAspectRatio = 0.62;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 80,
      ),
      color: ColorConstants.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: AppConstants.maxWidth,
          ),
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
                itemCount: _projects.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: childAspectRatio,
                ),
                itemBuilder: (context, index) {
                  return _buildProjectCard(context, _projects[index])
                      .animate()
                      .fadeIn(
                    duration: 400.ms,
                    delay: (index * 150).ms,
                  )
                      .slideY(
                    begin: .2,
                    end: 0,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProjectCard(BuildContext context, Map<String, dynamic> project) {
    return GlassCard(
      child: SingleChildScrollView( // استخدام سكرول خفيف داخل الكارت لمنع أي تداخل نهائياً
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(
                  project['image'],
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project['title'],
                    style: GoogleFonts.inter(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: ColorConstants.textWhite,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    project['description'],
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      height: 1.6,
                      color: ColorConstants.textGray,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (project['technologies'] as List)
                        .map(
                          (tech) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: ColorConstants.primary.withOpacity(.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          tech.toString(),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: ColorConstants.primary,
                          ),
                        ),
                      ),
                    )
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: ColorConstants.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final Uri url = Uri.parse(project['github']);
                        try {
                          if (await canLaunchUrl(url)) {
                            await launchUrl(
                              url,
                              mode: LaunchMode.externalApplication,
                            );
                          } else {
                            throw 'Could not launch ${project['github']}';
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error opening link: $e')),
                            );
                          }
                        }
                      },
                      child: Text(
                        "View Project",
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}