import 'package:flutter/material.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/responsive_layout.dart';

class FooterSection extends StatelessWidget {
  final VoidCallback? onBackToTop;

  const FooterSection({super.key, this.onBackToTop});

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 42),
      decoration: BoxDecoration(
        color: ColorConstants.darkNavy,
        border: Border(
          top: BorderSide(color: ColorConstants.border.withOpacity(0.6)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              Responsive(
                mobile: Column(
                  children: [
                    _buildFooterLogo(context, isAr),
                    const SizedBox(height: 20),
                    _buildBackToTop(context, isAr),
                  ],
                ),
                tablet: _buildDesktopRow(context, isAr),
                desktop: _buildDesktopRow(context, isAr),
              ),
              const SizedBox(height: 24),
              Divider(color: ColorConstants.border.withOpacity(0.5)),
              const SizedBox(height: 20),
              Responsive(
                mobile: Column(
                  children: [
                    _buildCopyright(context, isAr, centered: true),
                    const SizedBox(height: 8),
                    _buildSloganLine(),
                  ],
                ),
                tablet: _buildBottomRow(context, isAr),
                desktop: _buildBottomRow(context, isAr),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopRow(BuildContext context, bool isAr) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildFooterLogo(context, isAr),
        _buildBackToTop(context, isAr),
      ],
    );
  }

  Widget _buildBottomRow(BuildContext context, bool isAr) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCopyright(context, isAr, centered: false),
        _buildSloganLine(),
      ],
    );
  }

  Widget _buildFooterLogo(BuildContext context, bool isAr) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 48,
          height: 48,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            color: ColorConstants.cardSurface,
            borderRadius: BorderRadius.circular(12),
            border:
                Border.all(color: ColorConstants.lightBlue.withOpacity(0.45)),
          ),
          child: Image.asset('assets/images/modu_icon.png', fit: BoxFit.contain),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isAr ? AppConstants.developerNameAr : AppConstants.developerName,
              style: AppTextStyles.font(
                context,
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: ColorConstants.textWhite,
              ),
            ),
            Text(
              isAr
                  ? 'مطور منظومة MODU (ModuPOS & ModuX)'
                  : 'Creator of MODU (ModuPOS & ModuX)',
              style: AppTextStyles.font(
                context,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
                color: ColorConstants.lightBlue,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBackToTop(BuildContext context, bool isAr) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onBackToTop,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: ColorConstants.border),
            borderRadius: BorderRadius.circular(10),
            color: ColorConstants.cardSurface.withOpacity(0.6),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.arrow_upward_rounded,
                  color: ColorConstants.lightBlue, size: 17),
              const SizedBox(width: 6),
              Text(
                isAr ? 'العودة للأعلى' : 'Back to Top',
                style: AppTextStyles.font(
                  context,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: ColorConstants.textWhite,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCopyright(BuildContext context, bool isAr,
      {required bool centered}) {
    return Text(
      isAr
          ? '© ${DateTime.now().year} أحمد طارق — مطور Flutter ومنظومة MODU.'
          : '© ${DateTime.now().year} Ahmed Tarek — Flutter & POS Systems Engineer.',
      textAlign: centered ? TextAlign.center : TextAlign.start,
      style: AppTextStyles.font(
        context,
        fontSize: 13.5,
        color: ColorConstants.textGray,
      ),
    );
  }

  Widget _buildSloganLine() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text(
        'MODU • ${AppConstants.slogan}',
        style: AppTextStyles.latin(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: ColorConstants.emerald,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
