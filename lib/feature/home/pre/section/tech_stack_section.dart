import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class TechStackSection extends StatelessWidget {
  const TechStackSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final skills = [
      {
        'icon': Icons.flutter_dash_rounded,
        'title': 'Flutter',
        'desc': isAr
            ? 'تطبيقات Windows و Android و Web'
            : 'Windows Desktop, Mobile & Web Apps',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.code_rounded,
        'title': 'Dart',
        'desc': isAr
            ? 'برمجة حديثة عالية الأداء وآمنة'
            : 'Type-Safe Modern App Engineering',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.account_tree_rounded,
        'title': 'BLoC / Cubit',
        'desc': isAr
            ? 'إدارة حالة منظمة وقابلة للتوسع'
            : 'Scalable State Management',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.architecture_rounded,
        'title': 'Clean Architecture',
        'desc': isAr
            ? 'هيكلة معيارية وفصل طبقات الكود'
            : 'Modular & Maintainable Structure',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.storage_rounded,
        'title': 'SQLite (Offline-First)',
        'desc': isAr
            ? 'قواعد بيانات محلية ومعاملات ذرية'
            : 'Transactional Local DB & Migrations',
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.local_fire_department_rounded,
        'title': 'Firebase & Firestore',
        'desc': isAr
            ? 'المصادقة والمزامنة السحابية والوظائف'
            : 'Auth, Cloud Sync & Functions',
        'accent': ColorConstants.amber,
      },
      {
        'icon': Icons.lan_rounded,
        'title': 'Local LAN Sync Hub',
        'desc': isAr
            ? 'ربط عدة نقاط بيع داخل الشبكة المحلية'
            : 'Multi-POS Local Network Server',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.api_rounded,
        'title': 'REST APIs & Dio',
        'desc': isAr
            ? 'تكامل الشبكات ومعالجة الأخطاء'
            : 'Networking, Serialization & Retries',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.print_rounded,
        'title': 'POS Print Queues',
        'desc': isAr
            ? 'طباعة حرارية، مطبخ، وملصقات باركود'
            : 'Thermal, Kitchen & Barcode Printing',
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.picture_as_pdf_rounded,
        'title': 'PDF & Excel Engine',
        'desc': isAr
            ? 'تصدير التقارير وعروض الأسعار واستيراد Excel'
            : 'Automated Reports, Quotes & Import',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.lock_rounded,
        'title': 'Encrypted Backups',
        'desc': isAr
            ? 'تشفير البيانات وسياسات النسخ التلقائي'
            : 'Rolling Auto-Backups & Key Security',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.palette_rounded,
        'title': 'UI/UX & Git',
        'desc': isAr
            ? 'تصميم متجاوب Dark/Light و Git/GitHub'
            : 'Responsive Dark/Light UI & GitFlow',
        'accent': ColorConstants.primary,
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 84,
      ),
      color: ColorConstants.background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              SectionHeader(
                title: isAr ? 'المهارات والتقنيات' : 'TECH STACK & SKILLS',
                subtitle: isAr
                    ? 'التقنيات اللي بنيت بيها منظومة MODU'
                    : 'Technologies Powering My Work',
                description: isAr
                    ? 'مجموعة متكاملة من تقنيات Flutter وقواعد البيانات والشبكات المحلية والسحابة.'
                    : 'A full-spectrum cross-platform stack spanning local databases, LAN sync, Firebase cloud services, and desktop/mobile UI engineering.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1060 ? 4 : (w >= 720 ? 3 : (w >= 460 ? 2 : 1));
                  const spacing = 18.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: skills.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final sk = entry.value;
                      final accent = sk['accent'] as Color;

                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          borderColor: accent,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 22),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: accent.withOpacity(0.42)),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  sk['icon'] as IconData,
                                  size: 25,
                                  color: accent,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                sk['title'] as String,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.latin(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                sk['desc'] as String,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 13,
                                  color: ColorConstants.textGray,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 380.ms, delay: (idx * 45).ms)
                            .slideY(begin: 0.12, end: 0),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
