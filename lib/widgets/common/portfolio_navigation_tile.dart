import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/models/student_profile.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';

/// Reusable navigation tile for portfolio sections on the Home Screen.
class PortfolioNavigationTile extends StatelessWidget {
  const PortfolioNavigationTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  final PortfolioNavItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppSurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.softAlabaster,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(color: AppColors.hairlineBorder),
            ),
            child: Icon(
              item.icon,
              color: AppColors.midnightNavy,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: <Widget>[
                    Text(
                      item.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.midnightNavy,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.tealSoft,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        item.badgeLabel,
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.subtleTeal,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  item.subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.warmIvory,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(color: AppColors.hairlineBorder),
            ),
            child: const Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: AppColors.midnightNavy,
            ),
          ),
        ],
      ),
    );
  }
}
