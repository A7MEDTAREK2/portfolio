import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../widget/navbar.dart';
import '../section/hero_section.dart';
import '../section/about_section.dart';
import '../section/services_section.dart';
import '../section/projects_section.dart';
import '../section/tech_stack_section.dart'; // تم إضافة ملف الـ Tech Stack هنا
import '../section/process_section.dart';
import '../section/contact_section.dart';
import '../section/footer_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  int _currentNavIndex = 0;
  bool _isAutoScrolling = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  // تتبع مكان السكرول لتحديث الـ Navbar بناءً على الارتفاعات
  void _onScroll() {
    if (_isAutoScrolling) return;

    final offset = _scrollController.offset;

    int newIndex = 0;
    if (offset >= 3400) {
      newIndex = 4; // Contact
    } else if (offset >= 2600) {
      newIndex = 3; // About / Process
    } else if (offset >= 1800) {
      newIndex = 2; // Services / Tech Stack
    } else if (offset >= 700) {
      newIndex = 1; // Projects
    } else {
      newIndex = 0; // Home
    }

    if (_currentNavIndex != newIndex) {
      setState(() {
        _currentNavIndex = newIndex;
      });
    }
  }

  // دالة الانتقال السريع لأي سكشن عند الضغط عليه في الـ Navbar
  void _scrollToSection(int index) {
    setState(() {
      _currentNavIndex = index;
      _isAutoScrolling = true;
    });

    double targetOffset = 0.0;
    if (index == 0) targetOffset = 0.0;
    if (index == 1) targetOffset = 700.0;
    if (index == 2) targetOffset = 1800.0;
    if (index == 3) targetOffset = 2600.0;
    if (index == 4) targetOffset = 3500.0;

    _scrollController
        .animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    )
        .then((_) {
      Future.delayed(const Duration(milliseconds: 150), () {
        _isAutoScrolling = false;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.background,
      body: SafeArea(
        child: Column(
          children: [
            Navbar(
              selectedIndex: _currentNavIndex,
              onItemSelected: _scrollToSection,
            )
                .animate()
                .fadeIn(duration: 300.ms)
                .slideY(begin: -0.2, end: 0),
            Expanded(
              child: ListView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                children: [
                  HeroSection(
                    onGetInTouchPressed: () => _scrollToSection(4),
                  ),
                  const ProjectsSection(),
                  const ServicesSection(),
                  const TechStackSection(), // تم إضافته هنا عشان يظهر في الصفحة
                  const AboutSection(),
                  const ProcessSection(),
                  const ContactSection(),
                  RepaintBoundary(
                    child: FooterSection(
                      onBackToTop: () => _scrollToSection(0),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}