import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback? onGetInTouchPressed;
  final VoidCallback? onExploreModuPressed;

  const HeroSection({
    super.key,
    this.onGetInTouchPressed,
    this.onExploreModuPressed,
  });

  Future<void> _openUrl(String url, {BuildContext? context}) async {
    final uri = Uri.parse(url);
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (context != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open link: $e')),
        );
      }
    }
  }

  Future<void> _openCv(BuildContext context) async {
    final uri = Uri.base.resolve('Ahmed_Tarek_linkin.pdf');
    try {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open CV: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width >= 1040;
    final isMobile = width < 768;

    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: ColorConstants.heroGradient,
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -80,
            child: IgnorePointer(
              child: Container(
                width: 440,
                height: 440,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorConstants.primary.withOpacity(0.24),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -80,
            child: IgnorePointer(
              child: Container(
                width: 400,
                height: 400,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      ColorConstants.emerald.withOpacity(0.14),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 20 : 28,
                  vertical: isDesktop ? 74 : 44,
                ),
                child: isDesktop
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 12,
                            child: _buildCopy(context, centered: false),
                          ),
                          const SizedBox(width: 48),
                          Expanded(
                            flex: 10,
                            child: _buildProfileShowcase(context, size: 310),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _buildProfileShowcase(
                              context, size: isMobile ? 210 : 250),
                          const SizedBox(height: 36),
                          _buildCopy(context, centered: true),
                        ],
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopy(BuildContext context, {required bool centered}) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;
    final align =
        centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = centered ? TextAlign.center : TextAlign.start;

    return Column(
      crossAxisAlignment: align,
      children: [
        // Status & Flagship Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: ColorConstants.emerald.withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ColorConstants.emerald.withOpacity(0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorConstants.emerald,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  isAr
                      ? 'مؤسس ومطور منظومة MODU • متاح للعمل والمشاريع'
                      : 'Creator of MODU Ecosystem • Open to Opportunities',
                  style: AppTextStyles.font(
                    context,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: ColorConstants.emerald,
                  ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.14, end: 0),
        const SizedBox(height: 20),

        // Greeting
        Text(
          isAr ? 'أهلاً، أنا' : "Hello, I'm",
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 18 : 20,
            fontWeight: FontWeight.w600,
            color: ColorConstants.lightBlue,
          ),
        ),
        const SizedBox(height: 6),

        // Developer Name
        Text(
          isAr ? AppConstants.developerNameAr : AppConstants.developerName,
          textAlign: textAlign,
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 38 : 54,
            fontWeight: FontWeight.w800,
            color: ColorConstants.textWhite,
            height: 1.12,
          ),
        ).animate().fadeIn(duration: 420.ms, delay: 70.ms).slideY(begin: 0.12, end: 0),
        const SizedBox(height: 10),

        // Title with Gradient
        ShaderMask(
          shaderCallback: (bounds) =>
              ColorConstants.accentGradient.createShader(bounds),
          child: Text(
            isAr ? AppConstants.developerTitleAr : AppConstants.developerTitle,
            textAlign: textAlign,
            style: AppTextStyles.font(
              context,
              fontSize: isMobile ? 19 : 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ).animate().fadeIn(duration: 450.ms, delay: 130.ms),
        const SizedBox(height: 18),

        // Bio Focused on MODU Flagship System
        Text(
          isAr
              ? 'مهندس برمجيات متخصص في بناء أنظمة نقاط البيع (POS) وتطبيقات Flutter عبر المنصات (Windows, Android, Web). مصمم ومطور منظومة MODU الكاملة — نظام ModuPOS أوفلاين-أونلاين، تطبيق المالك ModuX، وخادم الشبكة الداخلية LAN Hub لخدمة 9 أنشطة تجارية.'
              : 'Software engineer specializing in production Flutter Desktop & Mobile systems. Architect and sole builder of the MODU Ecosystem — combining ModuPOS (offline-first SQLite desktop POS), ModuX (owner mobile app), and ModuPOS Hub (local LAN sync & print queue) across 9 business sectors.',
          textAlign: textAlign,
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 15.5 : 17,
            color: ColorConstants.textSecondary,
            height: 1.7,
          ),
        ).animate().fadeIn(duration: 480.ms, delay: 190.ms),
        const SizedBox(height: 28),

        // Primary CTAs (Get in Touch + Preview CV + Explore MODU)
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                backgroundColor: ColorConstants.primary,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: ColorConstants.primary.withOpacity(0.45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onGetInTouchPressed,
              icon: const Icon(Icons.mail_rounded, size: 19),
              label: Text(
                isAr ? 'تواصل معي' : 'Get in Touch',
                style: AppTextStyles.font(
                  context,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
                side: BorderSide(
                  color: ColorConstants.lightBlue.withOpacity(0.6),
                  width: 1.4,
                ),
                foregroundColor: ColorConstants.textWhite,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _openCv(context),
              icon: const Icon(Icons.description_rounded,
                  size: 19, color: ColorConstants.lightBlue),
              label: Text(
                isAr ? 'معاينة السيرة الذاتية (CV)' : 'Preview CV',
                style: AppTextStyles.font(
                  context,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: ColorConstants.textWhite,
                ),
              ),
            ),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                side: BorderSide(
                  color: ColorConstants.emerald.withOpacity(0.55),
                  width: 1.4,
                ),
                foregroundColor: ColorConstants.emerald,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: onExploreModuPressed,
              icon: const Icon(Icons.layers_rounded,
                  size: 19, color: ColorConstants.emerald),
              label: Text(
                isAr ? 'استكشف MODU' : 'Explore MODU',
                style: AppTextStyles.font(
                  context,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: ColorConstants.emerald,
                ),
              ),
            ),
          ],
        ).animate().fadeIn(duration: 500.ms, delay: 250.ms),
        const SizedBox(height: 26),

        // Quick Social Links Row
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: centered ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _socialBtn(context, Icons.code_rounded, 'GitHub', AppConstants.github),
            _socialBtn(context, Icons.work_rounded, 'LinkedIn', AppConstants.linkedin),
            _socialBtn(context, Icons.chat_rounded, 'WhatsApp', AppConstants.whatsapp),
            _socialBtn(context, Icons.facebook_rounded, 'MODU Page', AppConstants.facebook),
          ],
        ).animate().fadeIn(duration: 520.ms, delay: 300.ms),
      ],
    );
  }

  Widget _socialBtn(
      BuildContext context, IconData icon, String label, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _openUrl(url, context: context),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: ColorConstants.cardSurface.withOpacity(0.9),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: ColorConstants.border.withOpacity(0.8)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: ColorConstants.lightBlue),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTextStyles.latin(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: ColorConstants.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileShowcase(BuildContext context, {required double size}) {
    final isAr = LocaleScope.isAr(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            // Ambient Halo
            Container(
              width: size + 44,
              height: size + 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ColorConstants.primary.withOpacity(0.32),
                    ColorConstants.emerald.withOpacity(0.10),
                    Colors.transparent,
                  ],
                ),
              ),
            ),

            // Glowing Circular Portrait Frame
            Container(
              width: size,
              height: size,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: ColorConstants.accentGradient,
                boxShadow: [
                  BoxShadow(
                    color: ColorConstants.primary.withOpacity(0.4),
                    blurRadius: 36,
                    spreadRadius: 4,
                  ),
                ],
              ),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ColorConstants.darkNavy,
                ),
                child: ClipOval(
                  child: Transform.scale(
                    scale: 1.12,
                    child: Image.asset(
                      'assets/images/profile.png',
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Icon(Icons.person_rounded,
                            size: 90, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Floating MODU Flagship Badge (bottom)
            Positioned(
              bottom: -14,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                decoration: BoxDecoration(
                  color: ColorConstants.darkNavy.withOpacity(0.96),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: ColorConstants.lightBlue.withOpacity(0.75),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: ColorConstants.primary.withOpacity(0.35),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset('assets/images/modu_icon.png',
                        width: 24, height: 24, fit: BoxFit.contain),
                    const SizedBox(width: 9),
                    Text(
                      isAr
                          ? 'MODU • ModuPOS + ModuX'
                          : 'Creator of MODU • POS + Mobile',
                      style: AppTextStyles.font(
                        context,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: ColorConstants.textWhite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 30),

        // Engineering Highlight Chips under portrait
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: [
            _miniStat(context, Icons.desktop_windows_rounded, 'ModuPOS Desktop'),
            _miniStat(context, Icons.phone_android_rounded, 'ModuX Mobile'),
            _miniStat(context, Icons.lan_rounded, 'SQLite + LAN + Cloud'),
          ],
        ),
      ],
    ).animate().fadeIn(duration: 550.ms, delay: 140.ms).scale(
          begin: const Offset(0.94, 0.94),
          end: const Offset(1.0, 1.0),
        );
  }

  Widget _miniStat(BuildContext context, IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: ColorConstants.cardSurface.withOpacity(0.88),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ColorConstants.border.withOpacity(0.8)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: ColorConstants.emerald),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.latin(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: ColorConstants.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
