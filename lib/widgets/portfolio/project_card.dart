import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/link_launcher.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';

/// Showcase card for an individual project with visual banner, tech chips, and GitHub CTA.
class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onOpenGitHub,
  });

  final ProjectItem project;
  final VoidCallback onOpenGitHub;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool hasValidGitHub = LinkLauncher.isValidActionTarget(project.githubUrl);

    return AppSurfaceCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _ProjectMediaHeader(project: project),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: project.isPlaceholder
                        ? AppColors.champagneMuted
                        : AppColors.tealSoft,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    project.categoryLabel.toUpperCase(),
                    style: textTheme.labelSmall?.copyWith(
                      color: project.isPlaceholder
                          ? AppColors.midnightNavy
                          : AppColors.subtleTeal,
                      letterSpacing: 0.7,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  project.title,
                  softWrap: true,
                  style: AppTypography.display(
                    fontSize: 20,
                    weight: 700,
                    color: AppColors.midnightNavy,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  project.description,
                  softWrap: true,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: project.technologies
                      .map((String tech) => _TechnologyChip(label: tech))
                      .toList(),
                ),
                const SizedBox(height: AppSpacing.lg),
                const Divider(),
                const SizedBox(height: AppSpacing.md),
                if (hasValidGitHub)
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onOpenGitHub,
                      icon: const Icon(Icons.open_in_new_rounded, size: 18),
                      label: const Text('View on GitHub'),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.midnightNavy,
                        foregroundColor: AppColors.textOnDark,
                        side: const BorderSide(color: AppColors.midnightNavy),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.softAlabaster,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                      border: Border.all(color: AppColors.hairlineBorder),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        const Icon(
                          Icons.code_rounded,
                          size: 17,
                          color: AppColors.textMuted,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Flexible(
                          child: Text(
                            'GitHub repository link not yet added',
                            textAlign: TextAlign.center,
                            style: textTheme.labelLarge?.copyWith(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProjectMediaHeader extends StatelessWidget {
  const _ProjectMediaHeader({required this.project});

  final ProjectItem project;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppSpacing.radiusLg - 1),
      ),
      child: AspectRatio(
        aspectRatio: 16 / 7,
        child: Container(
          color: AppColors.midnightNavy,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (project.imageAssetPath != null)
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    project.imageAssetPath!,
                    width: 60,
                    height: 60,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return _IconEmblem(icon: project.icon);
                    },
                  ),
                )
              else
                _IconEmblem(icon: project.icon),
            ],
          ),
        ),
      ),
    );
  }
}

class _IconEmblem extends StatelessWidget {
  const _IconEmblem({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.deepSlate,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.darkHairlineBorder),
      ),
      child: Icon(
        icon,
        size: 30,
        color: AppColors.champagneLight,
      ),
    );
  }
}

class _TechnologyChip extends StatelessWidget {
  const _TechnologyChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: AppColors.softAlabaster,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.hairlineBorder),
      ),
      child: Text(
        label,
        style: AppTypography.body(
          fontSize: 12,
          weight: 600,
          color: AppColors.midnightNavy,
          height: 1.2,
        ),
      ),
    );
  }
}
