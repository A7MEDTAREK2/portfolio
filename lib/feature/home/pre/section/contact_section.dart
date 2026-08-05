import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';


class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  final List<Map<String, dynamic>> _contactMethods = const [
    {'icon': '📧', 'title': 'Email', 'value': AppConstants.email, 'action': 'mailto:'},
    {'icon': '💼', 'title': 'GitHub', 'value': 'GitHub', 'action': AppConstants.github},
    {'icon': '🔗', 'title': 'LinkedIn', 'value': 'LinkedIn', 'action': AppConstants.linkedin},
    {'icon': '📱', 'title': 'WhatsApp', 'value': 'WhatsApp', 'action': AppConstants.whatsapp},
    {'icon': '📞', 'title': 'Phone', 'value': AppConstants.phone, 'action': 'tel:'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 80),
      child: Container(
        constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
        margin: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SectionHeader(
              title: 'CONTACT',
              subtitle: "Let's Work Together",
            ),
            const SizedBox(height: 48),
            Row(
              children: [
                Expanded(
                  flex: 5,
                  child: _buildContactForm(),
                ),
                const SizedBox(width: 48),
                Expanded(
                  flex: 4,
                  child: _buildContactMethods(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactForm() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get in Touch',
            style: GoogleFonts.inter(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: ColorConstants.darkNavy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Have a project in mind? Let\'s discuss how I can help.',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: ColorConstants.secondaryNavy,
            ),
          ),
          const SizedBox(height: 24),
          _buildFormField('Name', Icons.person_outline),
          const SizedBox(height: 16),
          _buildFormField('Email', Icons.email_outlined),
          const SizedBox(height: 16),
          _buildFormField('Message', Icons.message_outlined, maxLines: 4),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              gradient: ColorConstants.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                'Send Message',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormField(String label, IconData icon, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: ColorConstants.darkNavy,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: ColorConstants.secondaryNavy),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorConstants.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorConstants.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: ColorConstants.primary, width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactMethods() {
    return Column(
      children: _contactMethods.map((method) {
        return _buildContactMethod(method);
      }).toList(),
    );
  }

  Widget _buildContactMethod(Map<String, dynamic> method) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorConstants.border.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: ColorConstants.lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                method['icon'] ?? '📧',
                style: GoogleFonts.inter(fontSize: 20),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method['title'] ?? '',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: ColorConstants.darkNavy,
                  ),
                ),
                Text(
                  method['value'] ?? '',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    color: ColorConstants.secondaryNavy,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.open_in_new, size: 18),
            onPressed: () async {
              final url = method['action'] ?? '';
              if (await canLaunchUrl(Uri.parse(url))) {
                await launchUrl(Uri.parse(url));
              }
            },
          ),
        ],
      ),
    );
  }
}