import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/student_profile_data.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/profile/profile_avatar.dart';
import 'package:student_profile_application/widgets/profile/profile_info_row.dart';

/// Dedicated screen presenting structured student profile information.
class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StudentProfile profile = StudentProfileData.current;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
      ),
      body: SafeArea(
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
                _ProfileBannerCard(profile: profile),
                SizedBox(height: sectionGap),
                const SectionHeader(
                  eyebrow: 'Academic Record',
                  title: 'Personal & Institute Details',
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
                        icon: Icons.person_outline_rounded,
                        label: 'Full Name',
                        value: profile.fullName,
                      ),
                      const Divider(),
                      ProfileInfoRow(
                        icon: Icons.account_balance_outlined,
                        label: 'University / Institute',
                        value: profile.university,
                      ),
                      const Divider(),
                      ProfileInfoRow(
                        icon: Icons.school_outlined,
                        label: 'Degree Program',
                        value: profile.degreeProgram,
                      ),
                      const Divider(),
                      ProfileInfoRow(
                        icon: Icons.verified_outlined,
                        label: 'Academic Status',
                        value: profile.academicStatus,
                      ),
                      const Divider(),
                      ProfileInfoRow(
                        icon: Icons.location_on_outlined,
                        label: 'Location',
                        value: profile.location,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sectionGap),
                const SectionHeader(
                  eyebrow: 'Background',
                  title: 'Short Biography',
                ),
                const SizedBox(height: AppSpacing.md),
                AppSurfaceCard(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.champagneMuted,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusSm),
                        ),
                        child: const Icon(
                          Icons.auto_stories_outlined,
                          size: 19,
                          color: AppColors.midnightNavy,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          profile.biography,
                          softWrap: true,
                          style: textTheme.bodyLarge?.copyWith(
                            color: AppColors.textPrimary,
                            height: 1.6,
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
    );
  }
}

class _ProfileBannerCard extends StatelessWidget {
  const _ProfileBannerCard({required this.profile});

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
        children: <Widget>[
          ProfileAvatar(
            assetPath: profile.avatarAssetPath,
            size: 92,
            heroTag: 'student-profile-avatar',
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            profile.fullName,
            textAlign: TextAlign.center,
            style: AppTypography.display(
              fontSize: 25,
              weight: 700,
              color: AppColors.textOnDark,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            profile.academicTitle,
            textAlign: TextAlign.center,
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
              profile.internshipTrack,
              textAlign: TextAlign.center,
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
