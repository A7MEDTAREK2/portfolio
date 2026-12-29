import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/responsive_layout.dart';

class Navbar extends StatelessWidget {
  final Function(int)? onItemSelected;
  final int selectedIndex;

  const Navbar({
    super.key,
    this.onItemSelected,
    this.selectedIndex = 0,
  });

  List<String> _menuItems(bool isAr) => isAr
      ? const [
          'الرئيسية',
          'منظومة MODU',
          'الخبرات',
          'المهارات',
          'عني والشاشات',
          'تواصل معي',
        ]
      : const [
          'Home',
          'MODU',
          'Capabilities',
          'Skills',
          'About',
          'Contact',
        ];

  void _select(int index) {
    onItemSelected?.call(index);
  }

  Future<void> _openWhatsApp(bool isAr) async {
    final uri = Uri.parse(AppConstants.whatsappContactUrl(isAr: isAr));
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: ColorConstants.darkNavy.withOpacity(0.94),
        border: Border(
          bottom: BorderSide(color: ColorConstants.border.withOpacity(0.7)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 14,
          ),
        ],
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Responsive(
            mobile: _buildMobileNav(context),
            tablet: _buildTabletNav(context),
            desktop: _buildDesktopNav(context),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopNav(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildIdentityLogo(context, showTagline: true),
        _buildMenuItems(context),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLangToggle(context),
            const SizedBox(width: 12),
            _buildCTAButton(context),
          ],
        ),
      ],
    );
  }

  Widget _buildTabletNav(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildIdentityLogo(context, showTagline: false),
        _buildMenuItems(context, compact: true),
        _buildLangToggle(context),
      ],
    );
  }

  Widget _buildMobileNav(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final items = _menuItems(isAr);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildIdentityLogo(context, showTagline: false),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLangToggle(context),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.menu_rounded,
                  color: ColorConstants.textWhite, size: 28),
              onPressed: () {
                showGeneralDialog(
                  context: context,
                  barrierDismissible: true,
                  barrierLabel: 'Menu',
                  barrierColor: Colors.black.withOpacity(0.6),
                  transitionDuration: const Duration(milliseconds: 240),
                  pageBuilder: (dialogCtx, _, __) {
                    return Align(
                      alignment: isAr
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      child: Material(
                        color: Colors.transparent,
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.78,
                          constraints: const BoxConstraints(maxWidth: 320),
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: ColorConstants.secondaryNavy,
                            border: Border(
                              left: isAr
                                  ? BorderSide.none
                                  : const BorderSide(
                                      color: ColorConstants.border),
                              right: isAr
                                  ? const BorderSide(
                                      color: ColorConstants.border)
                                  : BorderSide.none,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 22, vertical: 34),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _buildIdentityLogo(context,
                                        showTagline: false),
                                    IconButton(
                                      icon: const Icon(Icons.close_rounded,
                                          color: ColorConstants.textWhite),
                                      onPressed: () =>
                                          Navigator.pop(dialogCtx),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 28),
                                Expanded(
                                  child: ListView.builder(
                                    itemCount: items.length,
                                    itemBuilder: (_, index) {
                                      final isSelected =
                                          selectedIndex == index;
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5),
                                        child: ListTile(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          tileColor: isSelected
                                              ? ColorConstants.lightBlue
                                                  .withOpacity(0.14)
                                              : Colors.transparent,
                                          title: Text(
                                            items[index],
                                            style: AppTextStyles.font(
                                              context,
                                              fontSize: 16,
                                              fontWeight: isSelected
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                              color: isSelected
                                                  ? ColorConstants.lightBlue
                                                  : ColorConstants.textWhite,
                                            ),
                                          ),
                                          onTap: () {
                                            Navigator.pop(dialogCtx);
                                            _select(index);
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 14),
                                      backgroundColor: ColorConstants.primary,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      Navigator.pop(dialogCtx);
                                      _openWhatsApp(isAr);
                                    },
                                    icon: const Icon(Icons.chat_rounded,
                                        size: 18),
                                    label: Text(
                                      isAr ? 'تواصل معي' : 'Hire Me',
                                      style: AppTextStyles.font(
                                        context,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  transitionBuilder: (_, animation, __, child) {
                    return SlideTransition(
                      position: Tween<Offset>(
                        begin: Offset(isAr ? -1 : 1, 0),
                        end: Offset.zero,
                      ).animate(CurvedAnimation(
                          parent: animation, curve: Curves.easeOutCubic)),
                      child: child,
                    );
                  },
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildIdentityLogo(BuildContext context, {required bool showTagline}) {
    final isAr = LocaleScope.isAr(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _select(0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: ColorConstants.cardSurface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: ColorConstants.lightBlue.withOpacity(0.5),
                ),
                boxShadow: [
                  BoxShadow(
                    color: ColorConstants.primary.withOpacity(0.28),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Image.asset(
                'assets/images/modu_icon.png',
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isAr ? AppConstants.developerNameAr : AppConstants.developerName,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: ColorConstants.textWhite,
                  ),
                ),
                if (showTagline)
                  Text(
                    isAr
                        ? 'مطور منظومة MODU'
                        : 'Creator of MODU Ecosystem',
                    style: AppTextStyles.font(
                      context,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: ColorConstants.emerald,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItems(BuildContext context, {bool compact = false}) {
    final items = _menuItems(LocaleScope.isAr(context));
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: items.asMap().entries.map((entry) {
        final isSelected = selectedIndex == entry.key;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: compact ? 3 : 5),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _select(entry.key),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 10 : 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? ColorConstants.lightBlue.withOpacity(0.14)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected
                        ? ColorConstants.lightBlue.withOpacity(0.35)
                        : Colors.transparent,
                  ),
                ),
                child: Text(
                  entry.value,
                  style: AppTextStyles.font(
                    context,
                    fontSize: 14.5,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? ColorConstants.lightBlue
                        : ColorConstants.textSecondary,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildLangToggle(BuildContext context) {
    final scope = LocaleScope.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: scope.toggleLocale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: ColorConstants.cardSurface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: ColorConstants.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.language_rounded,
                  size: 16, color: ColorConstants.lightBlue),
              const SizedBox(width: 6),
              Text(
                scope.isArabic ? 'EN' : 'عربي',
                style: AppTextStyles.latin(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: ColorConstants.textWhite,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCTAButton(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openWhatsApp(isAr),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: ColorConstants.primaryGradient,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: ColorConstants.primary.withOpacity(0.38),
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.chat_rounded, color: Colors.white, size: 17),
              const SizedBox(width: 7),
              Text(
                isAr ? 'تواصل معي' : 'Hire Me',
                style: AppTextStyles.font(
                  context,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
