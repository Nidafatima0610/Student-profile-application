import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';

/// Academic timeline item with status dot, vertical stem, and milestone card.
class EducationTimelineTile extends StatelessWidget {
  const EducationTimelineTile({
    super.key,
    required this.milestone,
    required this.isLast,
  });

  final EducationMilestone milestone;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final Color nodeColor =
        milestone.isCurrent ? AppColors.subtleTeal : AppColors.midnightNavy;
    final Color nodeBg =
        milestone.isCurrent ? AppColors.tealSoft : AppColors.softAlabaster;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(
            width: 34,
            child: Column(
              children: <Widget>[
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: nodeBg,
                    shape: BoxShape.circle,
                    border: Border.all(color: nodeColor, width: 1.5),
                  ),
                  child: Icon(
                    milestone.icon,
                    size: 16,
                    color: nodeColor,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: AppColors.hairlineBorder,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.md),
              child: AppSurfaceCard(
                padding: const EdgeInsets.all(AppSpacing.lg),
                borderColor: milestone.isCurrent
                    ? AppColors.subtleTeal.withValues(alpha: 0.45)
                    : AppColors.hairlineBorder,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: milestone.isCurrent
                            ? AppColors.tealSoft
                            : AppColors.champagneMuted,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        milestone.periodLabel,
                        softWrap: true,
                        style: textTheme.labelSmall?.copyWith(
                          color: milestone.isCurrent
                              ? AppColors.subtleTeal
                              : AppColors.midnightNavy,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      milestone.title,
                      softWrap: true,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.midnightNavy,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      milestone.detail,
                      softWrap: true,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
