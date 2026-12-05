import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/portfolio_data.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';
import 'package:student_profile_application/widgets/common/screen_entrance.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/portfolio/education_timeline_tile.dart';
import 'package:student_profile_application/widgets/profile/profile_info_row.dart';

/// Displays academic record details and an educational progression timeline.
class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final EducationRecord record = PortfolioData.education;
    final List<EducationMilestone> timeline = PortfolioData.educationTimeline;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Education'),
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
                  _EducationHeroBanner(record: record),
                  SizedBox(height: sectionGap),
                  const SectionHeader(
                    eyebrow: 'Academic Details',
                    title: 'Program Overview',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppSurfaceCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    child: Column(
                      children: <Widget>[
                        ProfileInfoRow(
                          icon: Icons.school_outlined,
                          label: 'Degree Program',
                          value: record.degreeProgram,
                        ),
                        const Divider(),
                        ProfileInfoRow(
                          icon: Icons.account_balance_outlined,
                          label: 'University / Institute',
                          value: record.university,
                        ),
                        if (record.startingYear != null &&
                            record.startingYear!.isNotEmpty) ...<Widget>[
                          const Divider(),
                          ProfileInfoRow(
                            icon: Icons.event_outlined,
                            label: 'Starting Year',
                            value: record.startingYear!,
                          ),
                        ],
                        if (record.graduationYear != null &&
                            record.graduationYear!.isNotEmpty) ...<Widget>[
                          const Divider(),
                          ProfileInfoRow(
                            icon: Icons.workspace_premium_outlined,
                            label: 'Graduation Year',
                            value: record.graduationYear!,
                          ),
                        ],
                        const Divider(),
                        ProfileInfoRow(
                          icon: Icons.verified_outlined,
                          label: 'Academic Status',
                          value: record.academicStatus,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: sectionGap),
                  const SectionHeader(
                    eyebrow: 'Progression',
                    title: 'Academic Timeline',
                    subtitle:
                        'Milestones populated directly from your centralized education record.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...List<Widget>.generate(timeline.length, (int index) {
                    return EducationTimelineTile(
                      milestone: timeline[index],
                      isLast: index == timeline.length - 1,
                    );
                  }),
                  const SizedBox(height: AppSpacing.lg),
                  AppSurfaceCard(
                    backgroundColor: AppColors.softAlabaster,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 19,
                          color: AppColors.subtleTeal,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            record.academicFocusNote,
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

class _EducationHeroBanner extends StatelessWidget {
  const _EducationHeroBanner({required this.record});

  final EducationRecord record;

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
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.deepSlate,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.darkHairlineBorder),
            ),
            child: const Icon(
              Icons.school_outlined,
              size: 24,
              color: AppColors.champagneLight,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            record.degreeProgram,
            softWrap: true,
            style: AppTypography.display(
              fontSize: 23,
              weight: 700,
              color: AppColors.textOnDark,
              height: 1.22,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            record.university,
            softWrap: true,
            style: AppTypography.body(
              fontSize: 14,
              weight: 600,
              color: AppColors.champagneLight,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: AppColors.deepSlate,
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: AppColors.darkHairlineBorder),
            ),
            child: Text(
              record.academicStatus,
              style: AppTypography.body(
                fontSize: 12,
                weight: 500,
                color: AppColors.textOnDarkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
