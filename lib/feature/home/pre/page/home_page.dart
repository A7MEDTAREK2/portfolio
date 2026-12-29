import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/theme/app_colors.dart';
import '../widget/navbar.dart';
import '../section/hero_section.dart';
import '../section/projects_section.dart';
import '../section/services_section.dart';
import '../section/tech_stack_section.dart';
import '../section/about_section.dart';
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
  final List<GlobalKey> _sectionKeys = List.generate(6, (_) => GlobalKey());

  int _currentNavIndex = 0;
  bool _isAutoScrolling = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isAutoScrolling) return;

    int activeIndex = 0;
    for (int i = 0; i < _sectionKeys.length; i++) {
      final ctx = _sectionKeys[i].currentContext;
      if (ctx == null) continue;
      final box = ctx.findRenderObject() as RenderBox?;
      if (box == null) continue;
      final dy = box.localToGlobal(Offset.zero).dy;
      if (dy <= 220) {
        activeIndex = i;
      }
    }

    if (_currentNavIndex != activeIndex) {
      setState(() => _currentNavIndex = activeIndex);
    }
  }

  Future<void> _scrollToSection(int index) async {
    if (index < 0 || index >= _sectionKeys.length) return;
    setState(() {
      _currentNavIndex = index;
      _isAutoScrolling = true;
    });

    if (index == 0) {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
    } else {
      final ctx = _sectionKeys[index].currentContext;
      if (ctx != null) {
        await Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOutCubic,
          alignment: 0.0,
        );
      }
    }

    Future.delayed(const Duration(milliseconds: 180), () {
      if (mounted) _isAutoScrolling = false;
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
                .slideY(begin: -0.15, end: 0),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    KeyedSubtree(
                      key: _sectionKeys[0],
                      child: HeroSection(
                        onGetInTouchPressed: () => _scrollToSection(5),
                        onExploreModuPressed: () => _scrollToSection(1),
                      ),
                    ),
                    KeyedSubtree(
                      key: _sectionKeys[1],
                      child: const ProjectsSection(),
                    ),
                    KeyedSubtree(
                      key: _sectionKeys[2],
                      child: const ServicesSection(),
                    ),
                    KeyedSubtree(
                      key: _sectionKeys[3],
                      child: const TechStackSection(),
                    ),
                    KeyedSubtree(
                      key: _sectionKeys[4],
                      child: const AboutSection(),
                    ),
                    const ProcessSection(),
                    KeyedSubtree(
                      key: _sectionKeys[5],
                      child: const ContactSection(),
                    ),
                    RepaintBoundary(
                      child: FooterSection(
                        onBackToTop: () => _scrollToSection(0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
