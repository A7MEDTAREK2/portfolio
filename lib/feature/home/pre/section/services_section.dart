import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    final capabilities = [
      {
        'icon': Icons.devices_rounded,
        'title': isAr
            ? 'تطبيقات Flutter متعددة المنصات'
            : 'Cross-Platform Flutter Engineering',
        'description': isAr
            ? 'بناء تطبيقات إنتاجية لسطح المكتب Windows والموبايل Android والويب بـ Clean Architecture و BLoC/Cubit بأداء عالٍ وكود قابل للتوسع.'
            : 'Building production Windows Desktop, Android, and Web apps using Flutter, Clean Architecture, and BLoC/Cubit for high performance and maintainability.',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.storage_rounded,
        'title': isAr
            ? 'قواعد بيانات SQLite ومزامنة هيبريد'
            : 'Offline-First SQLite & Hybrid Sync',
        'description': isAr
            ? 'تصميم محركات بيانات محلية بمعاملات آمنة (Transactions)، طوابير تعديلات معلقة، حماية السجلات، ومزامنة سحابية تلقائية عند عودة الاتصال.'
            : 'Designing transactional SQLite databases with pending-change queues, stable record IDs, deletion propagation, and automatic cloud retry synchronization.',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.lan_rounded,
        'title': isAr
            ? 'شبكات محلية LAN وطوابير الطباعة'
            : 'Local LAN Hubs & Print Services',
        'description': isAr
            ? 'بناء خوادم شبكة داخلية لتبادل التحديثات بين عدة نقاط بيع بدون إنترنت، مع خدمات طباعة حرارية وطابور مهام للمطبخ والباركود.'
            : 'Developing local branch sync hubs for multi-POS terminals without internet dependency, paired with queued thermal receipt, kitchen, and barcode print services.',
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.cloud_done_rounded,
        'title': isAr
            ? 'تكامل Firebase و REST APIs'
            : 'Firebase & Cloud Backend Integration',
        'description': isAr
            ? 'ربط Firebase Authentication و Cloud Firestore بنطاق الفروع والمتاجر، وإدارة الاشتراكات والتراخيص وتكامل واجهات REST API عبر Dio.'
            : 'Integrating Firebase Auth, branch-scoped Cloud Firestore, licensing/subscription services, cloud functions, and structured REST APIs using Dio.',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.calculate_rounded,
        'title': isAr
            ? 'منطق أعمال ومعاملات مالية دقيقة'
            : 'Complex Domain & Financial Logic',
        'description': isAr
            ? 'هندسة تقسيم السداد، فصل نقدية الدرج عن التحويلات، خصم وصفات المطاعم، حاسبات تسعير المطابع، تتبع الدفعات والصلاحية، وكشوف الموردين.'
            : 'Engineering split payments, cash-drawer reconciliation, recipe ingredient deduction, print-shop calculators, expiry batch tracking, and running supplier ledgers.',
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.shield_rounded,
        'title': isAr
            ? 'الأمان والصلاحيات والنسخ المشفر'
            : 'RBAC Security, Backups & Reports',
        'description': isAr
            ? 'تطبيق صلاحيات دقيقة لكل دور وظيفي، سجلات رقابية، نسخ احتياطي تلقائي مشفر مع فحص السلامة، وتصدير تقارير PDF و Excel.'
            : 'Implementing role-based access control, audit trails, encrypted rolling automatic backups with integrity checks, and one-click PDF & Excel report exports.',
        'accent': ColorConstants.primary,
      },
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 84,
      ),
      color: ColorConstants.secondaryNavy.withOpacity(0.55),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              SectionHeader(
                title: isAr ? 'الخبرات والقدرات الهندسية' : 'CAPABILITIES & SERVICES',
                subtitle: isAr
                    ? 'ما أقدمه في بناء الأنظمة والتطبيقات'
                    : 'Engineering Capabilities Proven in MODU',
                description: isAr
                    ? 'كل قدرة من دول مطبّقة فعلياً داخل منظومة MODU الإنتاجية من التصميم وحتى التشغيل.'
                    : 'Every capability below is battle-tested in production inside the MODU Ecosystem — from local database engineering to multi-branch cloud sync.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 3 : (w >= 660 ? 2 : 1);
                  const spacing = 22.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: capabilities.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final f = entry.value;
                      final accent = f['accent'] as Color;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          borderColor: accent,
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: accent.withOpacity(0.45)),
                                ),
                                alignment: Alignment.center,
                                child: Icon(
                                  f['icon'] as IconData,
                                  size: 27,
                                  color: accent,
                                ),
                              ),
                              const SizedBox(height: 18),
                              Text(
                                f['title'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 18.5,
                                  fontWeight: FontWeight.w700,
                                  color: ColorConstants.textWhite,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                f['description'] as String,
                                style: AppTextStyles.font(
                                  context,
                                  fontSize: 14,
                                  color: ColorConstants.textSecondary,
                                  height: 1.65,
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 420.ms, delay: (idx * 85).ms)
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
