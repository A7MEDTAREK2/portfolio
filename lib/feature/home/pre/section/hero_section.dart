import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/responsive_layout.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: ResponsiveLayout(
        mobile: _buildMobileHero(),
        tablet: _buildTabletHero(),
        desktop: _buildDesktopHero(),
      ),
    );
  }

  Widget _buildDesktopHero() {
    return Container(
      constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: _buildHeroContent(),
          ),
          const SizedBox(width: 60),
          Expanded(
            flex: 5,
            child: _buildHeroImage(),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletHero() {
    return Container(
      constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _buildHeroContent(),
          const SizedBox(height: 40),
          _buildHeroImage(),
        ],
      ),
    );
  }

  Widget _buildMobileHero() {
    return Container(
      constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildHeroContent(),
          const SizedBox(height: 40),
          _buildHeroImage(),
        ],
      ),
    );
  }

  Widget _buildHeroContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: ColorConstants.lightBlue,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            'Hello, I\'m',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: ColorConstants.primary,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          AppConstants.developerName,
          style: GoogleFonts.inter(
            fontSize: 64,
            fontWeight: FontWeight.w800,
            color: ColorConstants.darkNavy,
            letterSpacing: -2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppConstants.developerTitle,
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: ColorConstants.primary,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          AppConstants.developerSubtitle,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w400,
            color: ColorConstants.secondaryNavy,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Building premium Flutter applications with 5+ years of experience. '
              'Specializing in POS systems and cross-platform development.',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: ColorConstants.secondaryNavy,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            _buildPrimaryButton(),
            const SizedBox(width: 16),
            _buildSecondaryButton(),
          ],
        ),
      ],
    );
  }

  Widget _buildHeroImage() {
    return Container(
      height: 500,
      decoration: BoxDecoration(
        color: ColorConstants.lightBlue,
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            ColorConstants.lightBlue,
            ColorConstants.primary.withOpacity(0.1),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.primary.withOpacity(0.2),
            blurRadius: 60,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    ColorConstants.primary.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.purple.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Center(
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: ColorConstants.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Center(
                child: Text(
                  '👨‍💻',
                  style: GoogleFonts.inter(fontSize: 80),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        gradient: ColorConstants.primaryGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: ColorConstants.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        'Hire Me',
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(color: ColorConstants.primary),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'View Projects',
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: ColorConstants.primary,
        ),
      ),
    );
  }
}