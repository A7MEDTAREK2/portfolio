import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  void _openLightbox(
      BuildContext context, String imagePath, String title, String caption) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.86),
      builder: (ctx) => Dialog(
        backgroundColor: ColorConstants.secondaryNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ColorConstants.border),
        ),
        insetPadding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020, maxHeight: 760),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            caption,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 13,
                              color: ColorConstants.textGray,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: ColorConstants.textWhite),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      color: const Color(0xFF0A1220),
                      child: Image.asset(imagePath, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 980;
    final isMobile = width < 768;

    final milestones = isAr
        ? const [
            'تصميم معمارية Clean Architecture و BLoC/Cubit لمنظومة MODU',
            'بناء محرك SQLite أوفلاين بمعاملات مالية ومخزنية متكاملة',
            'تطوير نظام ModuPOS Desktop لخدمة 9 أنشطة (بما فيها المطاعم والمطابع)',
            'تطوير خادم الشبكة الداخلية ModuPOS Hub وخدمة طابور الطباعة',
            'بناء تطبيق المالك ModuX للمتابعة والتحويلات والمشتريات والموردين',
            'إضافة تقسيم السداد، صلاحيات دقيقة، نسخ احتياطي مشفر وتصدير PDF/Excel',
          ]
        : const [
            'Architected Clean Architecture & BLoC/Cubit foundation for MODU',
            'Engineered offline-first transactional SQLite POS & inventory engine',
            'Built ModuPOS Windows Desktop across 9 sectors (deep Restaurants & Print Shops)',
            'Created ModuPOS Hub local LAN sync server & queued ModuPrintService',
            'Developed ModuX owner mobile app for branch analytics, transfers & suppliers',
            'Shipped split payments, RBAC, encrypted rolling backups & PDF/Excel exports',
          ];

    final screens = [
      {
        'image': 'assets/images/modu_split_pay.jpg',
        'tag': isAr ? 'رقابة الدرج' : 'Cash Control',
        'title': isAr ? 'تقسيم الدفع في نفس الفاتورة' : 'Split Payment Engine',
        'caption': isAr
            ? 'توزيع السداد بين الكاش والفيزا وإنستاباي مع حساب الفكة من النقدي فقط.'
            : 'Distribute invoice payments across Cash, Visa & InstaPay with cash-only change.',
      },
      {
        'image': 'assets/images/modu_sales_log.jpg',
        'tag': isAr ? 'سجل المبيعات' : 'Sales Ledger',
        'title': isAr
            ? 'فصل نقدية الدرج عن التحويلات'
            : 'Cash-in-Drawer Separation',
        'caption': isAr
            ? 'فصل فوري بين الكاش الفعلي في الدرج والتحويلات والمرتجعات.'
            : 'Live separation of physical drawer cash from transfers and returns.',
      },
      {
        'image': 'assets/images/modu_restaurant.png',
        'tag': isAr ? 'المطاعم والكافيهات' : 'Restaurants',
        'title': isAr
            ? 'إدارة الصالة والطاولات والوصفات'
            : 'Restaurant & Hall Module',
        'caption': isAr
            ? 'تقسيم الصالة لمناطق وطاولات، تيك أواي ودليفري، وتذكرة المطبخ.'
            : 'Zones, tables, dine-in/takeaway/delivery, recipes & kitchen tickets.',
      },
      {
        'image': 'assets/images/modu_print_calc.png',
        'tag': isAr ? 'المطابع والدعاية' : 'Print Shops',
        'title': isAr ? 'حاسبة تسعير المطابع' : 'Print Pricing Calculator',
        'caption': isAr
            ? 'حساب الورق والتشغيل والتشطيب والهالك والربح وإصدار عرض سعر PDF.'
            : 'Digital/offset paper, finishing, waste & margin calculator with PDF quotes.',
      },
      {
        'image': 'assets/images/modu_inventory.png',
        'tag': isAr ? 'المخزون والجرد' : 'Inventory',
        'title': isAr ? 'المخزون والمقاسات والصلاحية' : 'Stock, Sizes & Batches',
        'caption': isAr
            ? 'متابعة الأرصدة والمنخفض والنافد والتحويل بين الفروع.'
            : 'Per-size stock tracking, expiry batches, valuation & branch transfers.',
      },
      {
        'image': 'assets/images/modu_analytics.png',
        'tag': isAr ? 'التقارير والأرباح' : 'Analytics',
        'title': isAr ? 'لوحة التقارير والتصدير' : 'Analytics & PDF/Excel',
        'caption': isAr
            ? 'ملخص المبيعات والأرباح والأصناف والفروع مع تصدير PDF و Excel.'
            : 'Sales, profit, best-sellers & branch comparisons exported to PDF/Excel.',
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
              // Part 1: About Ahmed Tarek + MODU Milestones
              isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            flex: 5, child: _buildAboutBio(context, isAr)),
                        const SizedBox(width: 44),
                        Expanded(
                            flex: 5,
                            child: _buildMilestonesCard(
                                context, isAr, milestones)),
                      ],
                    )
                  : Column(
                      children: [
                        _buildAboutBio(context, isAr),
                        const SizedBox(height: 32),
                        _buildMilestonesCard(context, isAr, milestones),
                      ],
                    ),

              const SizedBox(height: 76),

              // Part 2: Live Production Screens Gallery
              SectionHeader(
                title: isAr ? 'لقطات حقيقية من النظام' : 'PRODUCTION SCREENSHOTS',
                subtitle: isAr
                    ? 'شاشات فعلية من داخل منظومة MODU'
                    : 'Inside the Live MODU Interfaces',
                description: isAr
                    ? 'اضغط على أي شاشة لتكبيرها ومراجعة التفاصيل البرمجية وتجربة الاستخدام.'
                    : 'Click any screenshot to zoom in and inspect the production UI and workflows.',
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1020 ? 3 : (w >= 660 ? 2 : 1);
                  const spacing = 22.0;
                  final cardW = (w - spacing * (cols - 1)) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: screens.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final sc = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: GlassCard(
                          padding: EdgeInsets.zero,
                          borderColor: ColorConstants.lightBlue,
                          onTap: () => _openLightbox(
                            context,
                            sc['image']!,
                            sc['title']!,
                            sc['caption']!,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(19)),
                                child: Container(
                                  height: 190,
                                  width: double.infinity,
                                  color: const Color(0xFF0A1220),
                                  padding: const EdgeInsets.all(8),
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.asset(
                                            sc['image']!,
                                            fit: BoxFit.contain,
                                            width: double.infinity,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        bottom: 6,
                                        left: isAr ? 6 : null,
                                        right: isAr ? null : 6,
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: ColorConstants.darkNavy
                                                .withOpacity(0.85),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: ColorConstants.lightBlue
                                                  .withOpacity(0.45),
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.zoom_in_rounded,
                                            size: 16,
                                            color: ColorConstants.lightBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sc['tag']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.emerald,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      sc['title']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 16.5,
                                        fontWeight: FontWeight.w700,
                                        color: ColorConstants.textWhite,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      sc['caption']!,
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 13.5,
                                        color: ColorConstants.textSecondary,
                                        height: 1.55,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 420.ms, delay: (idx * 75).ms)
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

  Widget _buildAboutBio(BuildContext context, bool isAr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: isAr ? 'عني' : 'ABOUT ME',
          subtitle: isAr ? 'من هو أحمد طارق؟' : 'Who I Am',
          centered: false,
        ),
        const SizedBox(height: 22),
        Text(
          isAr
              ? 'أنا أحمد طارق، مطور Flutter ومهندس أنظمة نقاط بيع (POS) شغوف ببناء برمجيات عملية عالية الأداء لسطح المكتب والموبايل والويب. أركّز على كتابة كود نظيف وقابل للتوسع يحل مشاكل تشغيلية حقيقية.'
              : "I'm Ahmed Tarek, a Flutter & POS Systems Engineer passionate about shipping reliable, high-performance software across Windows Desktop, Android, and Web. I focus on Clean Architecture, resilient offline-first data flows, and effortless UI/UX.",
          style: AppTextStyles.font(
            context,
            fontSize: 16,
            color: ColorConstants.textSecondary,
            height: 1.75,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          isAr
              ? 'بدلاً من مشاريع تدريبية صغيرة، كرّست خبرتي لبناء منظومة MODU بالكامل (ModuPOS + ModuX + ModuPOS Hub) — نظام هيبريد يجمع SQLite المحلي، الشبكة الداخلية LAN، ومزامنة السحابة Firebase لتشغيل 9 قطاعات تجارية مختلفة.'
              : 'Instead of small demo apps, I poured my engineering focus into building the complete MODU Ecosystem (ModuPOS, ModuX, and ModuPOS Hub) — combining local SQLite transactions, branch LAN networking, and Firebase cloud sync for real businesses.',
          style: AppTextStyles.font(
            context,
            fontSize: 16,
            color: ColorConstants.textSecondary,
            height: 1.75,
          ),
        ),
        const SizedBox(height: 26),
        Wrap(
          spacing: 28,
          runSpacing: 18,
          children: [
            _stat(context, '3', isAr ? 'تطبيقات في منظومة واحدة' : 'Apps in 1 Ecosystem'),
            _stat(context, '9', isAr ? 'أنشطة تجارية مدعومة' : 'Supported Sectors'),
            _stat(context, '12+', isAr ? 'تقنية وموديول متقدم' : 'Core Technologies'),
            _stat(context, '100%', isAr ? 'أوفلاين + سحابي' : 'Offline + Cloud'),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 450.ms).slideY(begin: 0.08, end: 0);
  }

  Widget _stat(BuildContext context, String num, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          num,
          style: AppTextStyles.latin(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: ColorConstants.lightBlue,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.font(
            context,
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: ColorConstants.textWhite,
          ),
        ),
      ],
    );
  }

  Widget _buildMilestonesCard(
      BuildContext context, bool isAr, List<String> milestones) {
    return GlassCard(
      borderColor: ColorConstants.emerald,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.timeline_rounded,
                  color: ColorConstants.emerald, size: 24),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  isAr
                      ? 'أبرز الإنجازات الهندسية في MODU'
                      : 'MODU Engineering Highlights',
                  style: AppTextStyles.font(
                    context,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...milestones.asMap().entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 24,
                    height: 24,
                    margin: const EdgeInsets.only(top: 2),
                    decoration: BoxDecoration(
                      color: ColorConstants.emerald.withOpacity(0.16),
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: ColorConstants.emerald.withOpacity(0.5),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Icon(Icons.check_rounded,
                        size: 14, color: ColorConstants.emerald),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      entry.value,
                      style: AppTextStyles.font(
                        context,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        color: ColorConstants.textWhite,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    ).animate().fadeIn(duration: 450.ms, delay: 120.ms).slideY(begin: 0.08, end: 0);
  }
}
