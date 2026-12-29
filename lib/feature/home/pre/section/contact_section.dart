import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constans/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widget/glass_card.dart';
import '../../../../core/widget/section_header.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _messageError;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage(bool isAr) async {
    setState(() {
      _nameError = _nameController.text.trim().isEmpty
          ? (isAr ? 'من فضلك اكتب اسمك' : 'Please enter your name')
          : null;
      _emailError = _emailController.text.trim().isEmpty
          ? (isAr ? 'من فضلك اكتب بريدك أو رقمك' : 'Please enter your email or phone')
          : null;
      _messageError = _messageController.text.trim().isEmpty
          ? (isAr ? 'من فضلك اكتب رسالتك' : 'Please enter your message')
          : null;
    });

    if (_nameError != null || _emailError != null || _messageError != null) {
      return;
    }

    final name = _nameController.text.trim();
    final contact = _emailController.text.trim();
    final message = _messageController.text.trim();

    final text = isAr
        ? 'السلام عليكم مهندس أحمد، أتواصل معاك من خلال البورتفوليو:\n\n'
            'الاسم: $name\n'
            'التواصل: $contact\n'
            'الرسالة:\n$message'
        : 'Hello Ahmed, reaching out from your Portfolio:\n\n'
            'Name: $name\n'
            'Contact: $contact\n'
            'Message:\n$message';

    final uri = Uri.parse(
        AppConstants.whatsappContactUrl(isAr: isAr, customText: text));
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        await launchUrl(uri, mode: LaunchMode.platformDefault);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error opening WhatsApp: $e')),
        );
      }
    }
  }

  Future<void> _launchAction(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(uri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAr = LocaleScope.isAr(context);
    final isMobile = MediaQuery.of(context).size.width < 768;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 28,
        vertical: 84,
      ),
      color: ColorConstants.secondaryNavy.withOpacity(0.55),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppConstants.maxWidth),
          child: Column(
            children: [
              SectionHeader(
                title: isAr ? 'تواصل معي' : 'CONTACT',
                subtitle: isAr ? 'خلّينا نشتغل سوا' : "Let's Work Together",
                description: isAr
                    ? 'سواء بتدور على مطور Flutter، مشروع POS مخصص، أو عاوز تجرب منظومة MODU لمشروعك — ابعتلي رسالة مباشرة.'
                    : 'Whether you are hiring a Flutter Engineer, need a custom POS/ERP system, or want a demo of MODU — reach out directly.',
              ),
              const SizedBox(height: 48),
              LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= 900) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildContactForm(context, isAr)
                              .animate()
                              .fadeIn(duration: 450.ms)
                              .slideY(begin: 0.08, end: 0),
                        ),
                        const SizedBox(width: 32),
                        Expanded(
                          flex: 4,
                          child: _buildDirectChannels(context, isAr)
                              .animate()
                              .fadeIn(duration: 450.ms, delay: 120.ms)
                              .slideY(begin: 0.08, end: 0),
                        ),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      _buildContactForm(context, isAr),
                      const SizedBox(height: 28),
                      _buildDirectChannels(context, isAr),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactForm(BuildContext context, bool isAr) {
    return GlassCard(
      borderColor: ColorConstants.lightBlue,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAr ? 'ابعتلي رسالة' : 'Send a Message',
            style: AppTextStyles.font(
              context,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            isAr
                ? 'املى البيانات وهتتفتح معاك رسالة واتساب جاهزة على رقمي مباشرة.'
                : 'Fill in your details to send me a formatted message directly on WhatsApp.',
            style: AppTextStyles.font(
              context,
              fontSize: 14,
              color: ColorConstants.textGray,
            ),
          ),
          const SizedBox(height: 22),
          _buildInput(
            context,
            label: isAr ? 'الاسم' : 'Name',
            hint: isAr ? 'اكتب اسمك' : 'Your full name',
            icon: Icons.person_outline_rounded,
            controller: _nameController,
            errorText: _nameError,
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
          ),
          const SizedBox(height: 16),
          _buildInput(
            context,
            label: isAr ? 'البريد الإلكتروني أو الهاتف' : 'Email or Phone',
            hint: isAr ? 'example@email.com' : 'you@company.com',
            icon: Icons.email_outlined,
            controller: _emailController,
            errorText: _emailError,
            onChanged: (_) {
              if (_emailError != null) setState(() => _emailError = null);
            },
          ),
          const SizedBox(height: 16),
          _buildInput(
            context,
            label: isAr ? 'الرسالة' : 'Message',
            hint: isAr
                ? 'اكتب تفاصيل المشروع أو الاستفسار...'
                : 'Tell me about your role, project, or MODU demo request...',
            icon: Icons.message_outlined,
            controller: _messageController,
            maxLines: 4,
            errorText: _messageError,
            onChanged: (_) {
              if (_messageError != null) setState(() => _messageError = null);
            },
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: ColorConstants.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 6,
                shadowColor: ColorConstants.primary.withOpacity(0.4),
              ),
              onPressed: () => _sendMessage(isAr),
              icon: const Icon(Icons.send_rounded, size: 19),
              label: Text(
                isAr ? 'إرسال عبر واتساب' : 'Send Message via WhatsApp',
                style: AppTextStyles.font(
                  context,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInput(
    BuildContext context, {
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    int maxLines = 1,
    String? errorText,
    ValueChanged<String>? onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.font(
            context,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: ColorConstants.textWhite,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          onChanged: onChanged,
          style: AppTextStyles.font(
            context,
            fontSize: 14.5,
            color: ColorConstants.textWhite,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.font(
              context,
              fontSize: 13.5,
              color: ColorConstants.textGray.withOpacity(0.7),
            ),
            errorText: errorText,
            filled: true,
            fillColor: ColorConstants.darkNavy.withOpacity(0.75),
            prefixIcon: Icon(icon, color: ColorConstants.lightBlue, size: 20),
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
              borderSide:
                  const BorderSide(color: ColorConstants.lightBlue, width: 1.8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: ColorConstants.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDirectChannels(BuildContext context, bool isAr) {
    final channels = [
      {
        'icon': Icons.chat_rounded,
        'title': 'WhatsApp',
        'value': AppConstants.phone,
        'url': AppConstants.whatsappContactUrl(isAr: isAr),
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.email_rounded,
        'title': isAr ? 'البريد الإلكتروني' : 'Email',
        'value': AppConstants.email,
        'url': 'mailto:${AppConstants.email}',
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.work_rounded,
        'title': 'LinkedIn',
        'value': 'Ahmed Tarek',
        'url': AppConstants.linkedin,
        'accent': ColorConstants.primary,
      },
      {
        'icon': Icons.code_rounded,
        'title': 'GitHub',
        'value': 'github.com/A7MEDTAREK2',
        'url': AppConstants.github,
        'accent': ColorConstants.lightBlue,
      },
      {
        'icon': Icons.facebook_rounded,
        'title': isAr ? 'صفحة MODU' : 'MODU Official Page',
        'value': 'MODU — ModuPOS & ModuX',
        'url': AppConstants.facebook,
        'accent': ColorConstants.emerald,
      },
      {
        'icon': Icons.phone_rounded,
        'title': isAr ? 'اتصال هاتفي' : 'Phone',
        'value': AppConstants.phone,
        'url': 'tel:${AppConstants.phone}',
        'accent': ColorConstants.primary,
      },
    ];

    return Column(
      children: channels.map((ch) {
        final accent = ch['accent'] as Color;
        return Padding(
          padding: const EdgeInsets.only(bottom: 13),
          child: GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            borderColor: accent,
            onTap: () => _launchAction(ch['url'] as String),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(11),
                    border: Border.all(color: accent.withOpacity(0.4)),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    ch['icon'] as IconData,
                    size: 21,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ch['title'] as String,
                        style: AppTextStyles.font(
                          context,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          ch['value'] as String,
                          style: AppTextStyles.latin(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: ColorConstants.textGray,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.open_in_new_rounded, size: 18, color: accent),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
