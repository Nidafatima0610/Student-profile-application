import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/portfolio_data.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/link_launcher.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';
import 'package:student_profile_application/widgets/common/screen_entrance.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/portfolio/contact_card.dart';

/// Displays contact channels and social links with safe external launch handling.
class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StudentProfile profile = StudentProfileData.current;
    final List<ContactItem> contacts = PortfolioData.contacts;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact'),
      ),
      body: SafeArea(
        child: ScreenEntrance(
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(
              top: AppSpacing.sm,
              bottom: AppSpacing.xxl,
            ),
            child: ResponsiveContentContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _ContactHeroBanner(profile: profile),
                  SizedBox(height: sectionGap),
                  const SectionHeader(
                    eyebrow: 'Connect',
                    title: 'Channels & Profiles',
                    subtitle:
                        'Interactive links launch externally once valid contact details are set in portfolio_data.dart.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...contacts.map(
                    (ContactItem item) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.md),
                      child: ContactCard(
                        item: item,
                        onTap: item.actionUri == null
                            ? null
                            : () => LinkLauncher.open(
                                  context,
                                  rawUrl: item.actionUri,
                                  label: item.label,
                                ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  AppSurfaceCard(
                    backgroundColor: AppColors.softAlabaster,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(
                          Icons.verified_user_outlined,
                          size: 19,
                          color: AppColors.subtleTeal,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            'Contact channels without a verified link remain inactive until valid details are added in portfolio_data.dart.',
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: sectionGap),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: const Text('Back to Home'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactHeroBanner extends StatelessWidget {
  const _ContactHeroBanner({required this.profile});

  final StudentProfile profile;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.midnightNavy,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.darkHairlineBorder),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x1E0F172A),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'DIRECT REACH',
            style: AppTypography.body(
              fontSize: 11,
              weight: 600,
              color: AppColors.champagneLight,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Get in Touch',
            style: AppTypography.display(
              fontSize: 24,
              weight: 700,
              color: AppColors.textOnDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '${profile.fullName} · ${profile.academicTitle}',
            softWrap: true,
            style: AppTypography.body(
              fontSize: 13.5,
              weight: 500,
              color: AppColors.textOnDarkMuted,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
