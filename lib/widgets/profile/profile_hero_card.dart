import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/widgets/profile/profile_avatar.dart';

/// Midnight-navy developer portfolio hero card displayed at the top of Home Screen.
class ProfileHeroCard extends StatelessWidget {
  const ProfileHeroCard({
    super.key,
    required this.profile,
    required this.onViewProfile,
  });

  final StudentProfile profile;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.midnightNavy,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.darkHairlineBorder),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x220F172A),
            blurRadius: 28,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isNarrow = constraints.maxWidth < 320;
          return Padding(
            padding: EdgeInsets.all(isNarrow ? AppSpacing.lg : AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _StatusBadge(label: profile.statusLabel),
                const SizedBox(height: AppSpacing.lg),
                if (isNarrow) ...<Widget>[
                  ProfileAvatar(
                    assetPath: profile.avatarAssetPath,
                    size: 72,
                    heroTag: 'student-profile-avatar',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _IdentityHeader(profile: profile),
                ] else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      ProfileAvatar(
                        assetPath: profile.avatarAssetPath,
                        size: 76,
                        heroTag: 'student-profile-avatar',
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(child: _IdentityHeader(profile: profile)),
                    ],
                  ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  profile.tagline,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.textOnDark,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  profile.shortIntroduction,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textOnDarkMuted,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  height: 1,
                  color: AppColors.darkHairlineBorder,
                ),
                const SizedBox(height: AppSpacing.lg),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: onViewProfile,
                    icon: const Icon(Icons.person_outline_rounded, size: 19),
                    label: const Text('View Student Profile'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.deepSlate,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.darkHairlineBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: Color(0xFF2AA198),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body(
                fontSize: 12,
                weight: 600,
                color: AppColors.champagneLight,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IdentityHeader extends StatelessWidget {
  const _IdentityHeader({required this.profile});

  final StudentProfile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          profile.fullName,
          style: AppTypography.display(
            fontSize: 24,
            weight: 700,
            color: AppColors.textOnDark,
            height: 1.18,
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          profile.academicTitle,
          style: AppTypography.body(
            fontSize: 13.5,
            weight: 600,
            color: AppColors.champagneLight,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
