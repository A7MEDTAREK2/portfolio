import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final steps = [
      {
        'step': '01',
        'title': isAr ? 'تحليل المتطلبات' : 'Discovery & Domain',
        'description': isAr
            ? 'فهم طبيعة النشاط، رحلة العمل اليومية، ومتطلبات التقارير والأجهزة بدقة.'
            : 'Understanding business workflows, edge cases, hardware needs, and reporting goals.',
      },
      {
        'step': '02',
        'title': isAr ? 'المعمارية وقواعد البيانات' : 'Architecture & DB',
        'description': isAr
            ? 'تصميم Clean Architecture، جداول SQLite، خطة المزامنة السحابية، وهيكلة الصلاحيات.'
            : 'Designing Clean Architecture layers, SQLite schemas, LAN/cloud sync, and RBAC.',
      },
      {
        'step': '03',
        'title': isAr ? 'التطوير وبناء الواجهات' : 'Cross-Platform Build',
        'description': isAr
            ? 'تطوير التطبيقات بـ Flutter و BLoC مع واجهة عصرية سريعة بوضعين Dark & Light.'
            : 'Building fast Flutter Desktop & Mobile modules with BLoC and polished Dark/Light UI.',
      },
      {
        'step': '04',
        'title': isAr ? 'الاختبار والتشغيل والدعم' : 'Testing & Launch',
        'description': isAr
            ? 'اختبار الأداء والطباعة والنسخ الاحتياطي، ثم الإطلاق والتطوير المستمر.'
            : 'Validating transactions, printing, and backups before production deployment.',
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
                title: isAr ? 'أسلوب العمل' : 'ENGINEERING PROCESS',
                subtitle: isAr
                    ? 'كيف أبني الأنظمة الإنتاجية؟'
                    : 'How I Engineer Production Systems',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 4 : (w >= 640 ? 2 : 1);
                  const spacing = 20.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: steps.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final st = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          padding: const EdgeInsets.all(22),
                          child: Column(
                            children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  gradient: ColorConstants.primaryGradient,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: ColorConstants.primary
                                          .withOpacity(0.35),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  st['step']!,
                                  style: AppTextStyles.latin(
                                    fontSize: 19,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                st['title']!,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 17.5,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                st['description']!,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 13.8,
                                  color: ColorConstants.textSecondary,
                                  height: 1.6,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 420.ms, delay: (idx * 90).ms)
                            .slideY(begin: 0.14, end: 0),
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
