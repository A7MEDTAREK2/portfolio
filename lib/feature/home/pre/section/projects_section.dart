import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  bool _previewDark = true;

  void _openLightbox(BuildContext context, String imagePath, String title) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.86),
      builder: (ctx) => Dialog(
        backgroundColor: ColorConstants.secondaryNavy,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: ColorConstants.border),
        ),
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 980, maxHeight: 720),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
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
                      color: const Color(0xFF0B1220),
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
    final isMobile = MediaQuery.of(context).size.width < 768;

    final modules = [
      {
        'badge': isAr ? 'تطبيق سطح المكتب • Windows' : 'Windows Desktop POS',
        'title': 'ModuPOS',
        'subtitle': isAr
            ? 'كاشير أوفلاين-أولاً + مخزون + مطاعم ومطابع'
            : 'Offline-First POS • Inventory • 9 Sectors',
        'description': isAr
            ? 'القلب الرئيسي لمنظومة MODU مبني بـ Flutter Windows وقاعدة SQLite محلية. يدعم البيع والطباعة أوفلاين 100%، تقسيم الدفع وفصل نقدية الدرج، وصفات المطاعم وحاسبات تسعير المطابع، الصلاحيات الدقيقة، النسخ الاحتياطي المشفر، وتصدير PDF و Excel.'
            : 'Core desktop POS & ERP engineered with Flutter Windows and transactional SQLite. Runs 100% offline with split payments, cash-drawer reconciliation, restaurant table & recipe workflows, print-shop pricing calculators, RBAC, encrypted rolling backups, and PDF/Excel reporting.',
        'tags': ['Flutter Desktop', 'BLoC / Cubit', 'SQLite', 'Clean Arch', 'PDF & Excel'],
        'image': 'assets/images/modu_pos_cashier.png',
        'isPhone': false,
        'accent': ColorConstants.lightBlue,
      },
      {
        'badge': isAr ? 'تطبيق الموبايل • Android' : 'Owner Mobile App',
        'title': 'ModuX',
        'subtitle': isAr
            ? 'لوحة تحكم حية + إدارة الفروع والمشتريات'
            : 'Live Analytics • Transfers • Purchasing',
        'description': isAr
            ? 'تطبيق المالك المربوط بالسحابة لمتابعة صافي المبيعات والأرباح والورديات لكل فرع من الهاتف، مع شاشات عمليات حقيقية لتنفيذ تحويلات المخزون والمقاسات بين الفروع، إنشاء فواتير الشراء، وإدارة كشوف حسابات الموردين.'
            : 'Cloud-synced companion app enabling business owners to monitor multi-branch sales, shifts, and low stock while executing real operations on mobile: inter-branch stock transfers, purchase invoices, supplier statements, and offline pending-sync queues.',
        'tags': ['Flutter Mobile', 'Firebase Auth', 'Cloud Firestore', 'Offline Queue', 'BLoC'],
        'image': 'assets/images/modu_mobile_app.png',
        'isPhone': true,
        'accent': ColorConstants.emerald,
      },
      {
        'badge': isAr ? 'خادم الشبكة والطباعة • LAN' : 'Local Server & Print Engine',
        'title': 'ModuPOS Hub & Print',
        'subtitle': isAr
            ? 'مزامنة شبكة محلية LAN + طابور طباعة ذكي'
            : 'Multi-Register LAN Sync + Print Queue',
        'description': isAr
            ? 'خادم فرع محلي يربط عدة أجهزة كاشير داخل نفس الفرع عبر الشبكة الداخلية LAN بدون إنترنت، مع جسر سحابي اختياري لـ Firestore، وخدمة ModuPrintService لإدارة طابور طباعة الفواتير والمطبخ وملصقات الباركود.'
            : 'Branch-level local hub synchronizing multiple POS terminals over LAN without external internet, paired with an optional Firestore cloud bridge and ModuPrintService for queued thermal receipt, kitchen ticket, and barcode label printing.',
        'tags': ['Local LAN Hub', 'Sync Engine', 'Print Queue', 'Firestore Bridge', 'Multi-POS'],
        'image': 'assets/images/modu_analytics.png',
        'isPhone': false,
        'accent': ColorConstants.primary,
      },
    ];

    final sectors = isAr
        ? const [
            'المطاعم والكافيهات',
            'المطابع والدعاية',
            'السوبر ماركت',
            'الصيدليات',
            'محلات الملابس',
            'الأحذية والشنط',
            'الموبايلات والإلكترونيات',
            'التجميل والعطور',
            'المكتبات والأدوات المدرسية',
          ]
        : const [
            'Restaurants & Cafés',
            'Print Shops & Ads',
            'Supermarkets',
            'Pharmacies',
            'Clothing Stores',
            'Footwear & Bags',
            'Mobiles & Electronics',
            'Cosmetics & Perfumes',
            'Bookstores & Stationery',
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
                title: isAr ? 'المشروع الرئيسي • منظومة MODU' : 'FLAGSHIP ECOSYSTEM • MODU',
                subtitle: isAr
                    ? 'منظومة متكاملة من 3 تطبيقات تخدم 9 أنشطة تجارية'
                    : 'One Complete Product Suite — Engineered End-to-End',
                description: isAr
                    ? 'بدلاً من عرض تطبيقات تجريبية صغيرة، هذا البورتفوليو يعرض منظومة MODU الإنتاجية الكاملة التي صممتها وبنيتها من الصفر: سطح مكتب، موبايل، وشبكة داخلية.'
                    : 'Rather than small demo apps, my portfolio centers on MODU — a full production ecosystem I architected and built across desktop, mobile, local LAN, and cloud.',
              ),
              const SizedBox(height: 44),

              // 3 MODU Modules
              LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final cols = w >= 1040 ? 3 : (w >= 680 ? 2 : 1);
                  const spacing = 24.0;
                  final cardW = (w - (spacing * (cols - 1))) / cols;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: modules.asMap().entries.map((entry) {
                      final idx = entry.key;
                      final item = entry.value;
                      return SizedBox(
                        width: cardW,
                        child: _buildModuleCard(context, item)
                            .animate()
                            .fadeIn(duration: 450.ms, delay: (idx * 120).ms)
                            .slideY(begin: 0.14, end: 0),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 36),

              // 9 Supported Business Sectors Strip
              GlassCard(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                borderColor: ColorConstants.emerald,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.storefront_rounded,
                            size: 20, color: ColorConstants.emerald),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            isAr
                                ? 'الأنشطة الـ 9 المدعومة داخل MODU (مع تخصيص متكامل للمطاعم والمطابع)'
                                : '9 Business Sectors Engineered Inside MODU (Deep Workflows for Restaurants & Print Shops)',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: ColorConstants.textWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: sectors.asMap().entries.map((e) {
                        final isFlagshipSector = e.key < 2;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: isFlagshipSector
                                ? ColorConstants.emerald.withOpacity(0.14)
                                : ColorConstants.darkNavy.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: isFlagshipSector
                                  ? ColorConstants.emerald.withOpacity(0.55)
                                  : ColorConstants.border,
                            ),
                          ),
                          child: Text(
                            e.value,
                            style: AppTextStyles.font(
                              context,
                              fontSize: 13.5,
                              fontWeight: isFlagshipSector
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: isFlagshipSector
                                  ? ColorConstants.emerald
                                  : ColorConstants.textSecondary,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 36),

              // Interactive Dark / Light Mode Switcher Preview
              _buildDarkLightInteractiveCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, Map<String, dynamic> item) {
    final isAr = LocaleScope.isAr(context);
    final accent = item['accent'] as Color;
    final isPhone = item['isPhone'] as bool;
    final img = item['image'] as String;
    final title = item['title'] as String;

    return GlassCard(
      padding: EdgeInsets.zero,
      borderColor: accent,
      onTap: () => _openLightbox(context, img, '$title — ${item['subtitle']}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(19)),
            child: Container(
              height: 215,
              width: double.infinity,
              color: const Color(0xFF0A1222),
              padding: const EdgeInsets.all(10),
              child: Stack(
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(isPhone ? 16 : 10),
                      child: Image.asset(
                        img,
                        fit: BoxFit.contain,
                        height: 195,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6,
                    right: isAr ? 6 : null,
                    left: isAr ? null : 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: ColorConstants.darkNavy.withOpacity(0.92),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: accent.withOpacity(0.6)),
                      ),
                      child: Text(
                        item['badge'] as String,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.latin(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: ColorConstants.textWhite,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item['subtitle'] as String,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: accent,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item['description'] as String,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 14,
                    color: ColorConstants.textSecondary,
                    height: 1.65,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (item['tags'] as List<String>).map((tag) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.11),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: accent.withOpacity(0.32)),
                      ),
                      child: Text(
                        tag,
                        style: AppTextStyles.latin(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ColorConstants.textWhite,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDarkLightInteractiveCard(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isDesktop = MediaQuery.of(context).size.width >= 920;

    return GlassCard(
      borderColor: ColorConstants.lightBlue,
      padding: EdgeInsets.all(isDesktop ? 32 : 20),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(flex: 5, child: _buildThemeCopy(context, isAr)),
                const SizedBox(width: 32),
                Expanded(flex: 7, child: _buildThemePreviewImage(context, isAr)),
              ],
            )
          : Column(
              children: [
                _buildThemeCopy(context, isAr),
                const SizedBox(height: 24),
                _buildThemePreviewImage(context, isAr),
              ],
            ),
    );
  }

  Widget _buildThemeCopy(BuildContext context, bool isAr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: ColorConstants.emerald.withOpacity(0.14),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ColorConstants.emerald.withOpacity(0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome_rounded,
                  size: 15, color: ColorConstants.emerald),
              const SizedBox(width: 6),
              Text(
                isAr ? 'معاينة UI تفاعلية' : 'Interactive UI Engineering',
                style: AppTextStyles.font(
                  context,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: ColorConstants.emerald,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          isAr
              ? 'نظام تصميم عصري بوضعين Dark & Light داخل ModuPOS'
              : 'Dynamic Dark & Light Design System Built in Flutter',
          style: AppTextStyles.font(
            context,
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: ColorConstants.textWhite,
            height: 1.3,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          isAr
              ? 'صممت واجهة الكاشير لتكون مريحة للعين في الشيفتات الطويلة مع التبديل الفوري بين الوضع الليلي والنهاري وسهولة البحث وتعديل الأصناف.'
              : 'Engineered for high-speed counter operations and all-day eye comfort with instant Dark & Light theme switching, fast barcode filtering, and responsive layouts.',
          style: AppTextStyles.font(
            context,
            fontSize: 14.5,
            color: ColorConstants.textSecondary,
            height: 1.65,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _themeChip(
              context,
              active: _previewDark,
              icon: Icons.dark_mode_rounded,
              label: isAr ? 'الوضع الليلي (Dark)' : 'Dark Mode',
              onTap: () => setState(() => _previewDark = true),
            ),
            _themeChip(
              context,
              active: !_previewDark,
              icon: Icons.light_mode_rounded,
              label: isAr ? 'الوضع النهاري (Light)' : 'Light Mode',
              onTap: () => setState(() => _previewDark = false),
            ),
          ],
        ),
      ],
    );
  }

  Widget _themeChip(
    BuildContext context, {
    required bool active,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
            gradient: active ? ColorConstants.primaryGradient : null,
            color: active ? null : ColorConstants.secondaryNavy,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: active ? ColorConstants.lightBlue : ColorConstants.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon,
                  size: 18,
                  color: active ? Colors.white : ColorConstants.textGray),
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.font(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: active ? Colors.white : ColorConstants.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemePreviewImage(BuildContext context, bool isAr) {
    final path = _previewDark
        ? 'assets/images/modu_pos_dark.png'
        : 'assets/images/modu_pos_light.png';
    final label = _previewDark
        ? (isAr ? 'ModuPOS — الوضع الليلي' : 'ModuPOS — Dark Mode')
        : (isAr ? 'ModuPOS — الوضع النهاري' : 'ModuPOS — Light Mode');

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openLightbox(context, path, label),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0A1222),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: ColorConstants.lightBlue.withOpacity(0.4),
              width: 1.4,
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Image.asset(
                  path,
                  key: ValueKey(path),
                  fit: BoxFit.contain,
                  width: double.infinity,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
