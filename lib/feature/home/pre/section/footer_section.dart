import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';


class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      color: ColorConstants.darkNavy,
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildFooterLogo(),
                _buildSocialLinks(),
                _buildBackToTop(),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: ColorConstants.secondaryNavy),
            const SizedBox(height: 24),
            _buildFooterBottom(),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterLogo() {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: ColorConstants.primaryGradient,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              'AT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          AppConstants.developerName,
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSocialLinks() {
    final socialLinks = [
      {'icon': '💼', 'url': AppConstants.github},
      {'icon': '🔗', 'url': AppConstants.linkedin},
      {'icon': '📱', 'url': AppConstants.whatsapp},
    ];

    return Row(
      children: socialLinks.map((link) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorConstants.secondaryNavy.withOpacity(0.5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: InkWell(
            onTap: () async {
              if (await canLaunchUrl(Uri.parse(link['url']!))) {
                await launchUrl(Uri.parse(link['url']!));
              }
            },
            child: Text(
              link['icon'] ?? '🔗',
              style: GoogleFonts.inter(fontSize: 18),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildBackToTop() {
    return InkWell(
      onTap: () {
        // Scroll to top logic would be implemented here
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: ColorConstants.secondaryNavy),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.arrow_upward,
              color: Colors.white,
              size: 16,
            ),
            const SizedBox(width: 4),
            Text(
              'Back to Top',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooterBottom() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '© ${DateTime.now().year} ${AppConstants.developerName}. All rights reserved.',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.white.withOpacity(0.6),
          ),
        ),
        Text(
          'Built with ❤️ using Flutter',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.white.withOpacity(0.6),
          ),
        ),
      ],
    );
  }
}