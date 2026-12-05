import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/data/portfolio_data.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/responsive_layout.dart';
import 'package:student_profile_application/widgets/common/screen_entrance.dart';
import 'package:student_profile_application/widgets/common/section_header.dart';
import 'package:student_profile_application/widgets/portfolio/skill_card.dart';

/// Displays core technical skills grouped by discipline without fabricated ratings.
class SkillsScreen extends StatelessWidget {
  const SkillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<SkillGroup> groups = PortfolioData.skillGroups;
    final List<SkillItem> allSkills =
        groups.expand((SkillGroup group) => group.skills).toList();
    final double sectionGap = ResponsiveLayout.sectionGap(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Skills'),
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
                  _SkillsSummaryBanner(skills: allSkills),
                  SizedBox(height: sectionGap),
                  ...groups.map((SkillGroup group) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: sectionGap),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SectionHeader(
                            eyebrow: 'Toolkit',
                            title: group.title,
                            subtitle: group.subtitle,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          _ResponsiveSkillsGrid(skills: group.skills),
                        ],
                      ),
                    );
                  }),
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

class _SkillsSummaryBanner extends StatelessWidget {
  const _SkillsSummaryBanner({required this.skills});

  final List<SkillItem> skills;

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
            'TECHNICAL CAPABILITIES',
            style: AppTypography.body(
              fontSize: 11,
              weight: 600,
              color: AppColors.champagneLight,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Core Languages & Tools',
            style: AppTypography.display(
              fontSize: 24,
              weight: 700,
              color: AppColors.textOnDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Focused on clean mobile UI engineering, object-oriented fundamentals, and version-controlled collaboration.',
            style: AppTypography.body(
              fontSize: 13.5,
              weight: 400,
              color: AppColors.textOnDarkMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: skills.map((SkillItem skill) {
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
                    Icon(
                      skill.icon,
                      size: 14,
                      color: AppColors.champagneLight,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      skill.name,
                      style: AppTypography.body(
                        fontSize: 12,
                        weight: 600,
                        color: AppColors.textOnDark,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _ResponsiveSkillsGrid extends StatelessWidget {
  const _ResponsiveSkillsGrid({required this.skills});

  final List<SkillItem> skills;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool twoColumns = constraints.maxWidth >= 420 && skills.length > 1;
        if (!twoColumns) {
          return Column(
            children: skills
                .map(
                  (SkillItem skill) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: SkillCard(skill: skill),
                  ),
                )
                .toList(),
          );
        }

        final List<Widget> rows = <Widget>[];
        for (int i = 0; i < skills.length; i += 2) {
          final bool hasSecond = i + 1 < skills.length;
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Expanded(child: SkillCard(skill: skills[i])),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: hasSecond
                          ? SkillCard(skill: skills[i + 1])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Column(children: rows);
      },
    );
  }
}
