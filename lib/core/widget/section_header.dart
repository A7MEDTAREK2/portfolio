import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? description;
  final bool centered;

  const SectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.description,
    this.centered = true,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
          decoration: BoxDecoration(
            color: ColorConstants.lightBlue.withOpacity(0.12),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: ColorConstants.lightBlue.withOpacity(0.38),
            ),
          ),
          child: Text(
            title,
            style: AppTextStyles.font(
              context,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: ColorConstants.lightBlue,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          subtitle,
          style: AppTextStyles.font(
            context,
            fontSize: isMobile ? 28 : 38,
            fontWeight: FontWeight.w800,
            color: ColorConstants.textWhite,
            height: 1.25,
          ),
          textAlign: centered ? TextAlign.center : TextAlign.start,
        ),
        if (description != null) ...[
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              description!,
              style: AppTextStyles.font(
                context,
                fontSize: isMobile ? 15 : 17,
                fontWeight: FontWeight.w400,
                color: ColorConstants.textGray,
                height: 1.65,
              ),
              textAlign: centered ? TextAlign.center : TextAlign.start,
            ),
          ),
        ],
        const SizedBox(height: 18),
        Container(
          width: 64,
          height: 4,
          decoration: BoxDecoration(
            gradient: ColorConstants.accentGradient,
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ],
    );
  }
}
