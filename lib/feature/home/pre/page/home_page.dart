import 'package:flutter/material.dart';

import '../section/about_section.dart';
import '../section/hero_section.dart';
import '../section/projects_section.dart';
import '../section/services_section.dart';
import '../section/tech_stack_section.dart';
import '../widget/navbar.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            NavigationBarSection(),
            HeroSection(),
            TechStackSection(),
            ProjectsSection(),
            AboutSection(),
            ServicesSection(),
            // ProcessSection(),
            // ContactSection(),
            // FooterSection(),
          ],
        ),
      ),
    );
  }
}