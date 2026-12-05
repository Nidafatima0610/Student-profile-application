import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/portfolio_data.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/link_launcher.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';
import 'package:student_profile_application/widgets/common/screen_entrance.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/portfolio/project_card.dart';

/// Showcase screen presenting at least three student software projects.
class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const List<ProjectItem> projects = PortfolioData.projects;
    final TextTheme textTheme = Theme.of(context).textTheme;
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects'),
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
                  _ProjectsHeroBanner(projectCount: projects.length),
                  SizedBox(height: sectionGap),
                  const SectionHeader(
                    eyebrow: 'Showcase',
                    title: 'Featured Projects',
                    subtitle:
                        'Update project titles, descriptions, and GitHub links centrally in portfolio_data.dart.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ...projects.map(
                    (ProjectItem project) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                      child: ProjectCard(
                        project: project,
                        onOpenGitHub: () => LinkLauncher.open(
                          context,
                          rawUrl: project.githubUrl,
                          label: '${project.title} GitHub repository',
                        ),
                      ),
                    ),
                  ),
                  AppSurfaceCard(
                    backgroundColor: AppColors.softAlabaster,
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Icon(
                          Icons.edit_note_rounded,
                          size: 20,
                          color: AppColors.subtleTeal,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            'Project entries and GitHub repository links are managed centrally in portfolio_data.dart and activate automatically once verified URLs are added.',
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

class _ProjectsHeroBanner extends StatelessWidget {
  const _ProjectsHeroBanner({required this.projectCount});

  final int projectCount;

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
            'PORTFOLIO WORK',
            style: AppTypography.body(
              fontSize: 11,
              weight: 600,
              color: AppColors.champagneLight,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Projects Showcase',
            style: AppTypography.display(
              fontSize: 24,
              weight: 700,
              color: AppColors.textOnDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Highlighting $projectCount structured portfolio entries with technology stacks and GitHub repository actions.',
            style: AppTypography.body(
              fontSize: 13.5,
              weight: 400,
              color: AppColors.textOnDarkMuted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
