import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constans/app_constants.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/responsive_layout.dart';

class NavigationBarSection extends StatefulWidget {
  const NavigationBarSection({super.key});

  @override
  State<NavigationBarSection> createState() => _NavigationBarSectionState();
}

class _NavigationBarSectionState extends State<NavigationBarSection> {
  int _selectedIndex = 0;
  final ScrollController _scrollController = ScrollController();

  final List<String> _menuItems = [
    'Home',
    'Projects',
    'Services',
    'About',
    'Contact',
  ];

  void _scrollToSection(int index) {
    setState(() => _selectedIndex = index);
    // Scroll logic would be implemented here
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        border: Border(
          bottom: BorderSide(color: ColorConstants.border.withOpacity(0.3)),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: ResponsiveLayout(
        mobile: _buildMobileNav(),
        tablet: _buildTabletNav(),
        desktop: _buildDesktopNav(),
      ),
    );
  }

  Widget _buildDesktopNav() {
    return Container(
      constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(),
          _buildMenuItems(),
          _buildCTAButton(),
        ],
      ),
    );
  }

  Widget _buildTabletNav() {
    return Container(
      constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
      margin: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildLogo(),
          _buildMenuItems(),
        ],
      ),
    );
  }

  Widget _buildMobileNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildLogo(),
        IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Show mobile drawer
          },
        ),
      ],
    );
  }

  Widget _buildLogo() {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            gradient: ColorConstants.primaryGradient,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Center(
            child: Text(
              'AT',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          AppConstants.developerName,
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ColorConstants.darkNavy,
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItems() {
    return Row(
      children: _menuItems.asMap().entries.map((entry) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () => _scrollToSection(entry.key),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: _selectedIndex == entry.key
                      ? ColorConstants.lightBlue
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  entry.value,
                  style: GoogleFonts.inter(
                    fontSize: 15,
                    fontWeight: _selectedIndex == entry.key
                        ? FontWeight.w600
                        : FontWeight.w500,
                    color: _selectedIndex == entry.key
                        ? ColorConstants.primary
                        : ColorConstants.secondaryNavy,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCTAButton() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        gradient: ColorConstants.primaryGradient,
        borderRadius: BorderRadius.circular(10),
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
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}