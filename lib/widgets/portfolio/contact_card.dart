import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:student_profile_application/models/portfolio_sections.dart';
import 'package:student_profile_application/utils/app_spacing.dart';
import 'package:student_profile_application/utils/link_launcher.dart';
import 'package:student_profile_application/widgets/common/app_surface_card.dart';

/// Interactive card representing a contact channel or social profile link.
class ContactCard extends StatelessWidget {
  const ContactCard({
    super.key,
    required this.item,
    this.onTap,
  });

  final ContactItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool hasAction = item.actionUri != null;
    final bool isValidLiveLink = LinkLauncher.isValidActionTarget(item.actionUri);

    return AppSurfaceCard(
      onTap: hasAction ? onTap : null,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: isValidLiveLink
                  ? AppColors.midnightNavy
                  : AppColors.softAlabaster,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(
                color: isValidLiveLink
                    ? AppColors.midnightNavy
                    : AppColors.hairlineBorder,
              ),
            ),
            child: Icon(
              item.icon,
              size: 20,
              color: isValidLiveLink
                  ? AppColors.champagneLight
                  : AppColors.midnightNavy,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  item.label.toUpperCase(),
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.textMuted,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  item.displayValue,
                  softWrap: true,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.midnightNavy,
                    height: 1.35,
                  ),
                ),
                if (item.helperLabel != null) ...<Widget>[
                  const SizedBox(height: 3),
                  Text(
                    item.helperLabel!,
                    softWrap: true,
                    style: textTheme.bodySmall?.copyWith(
                      color: isValidLiveLink
                          ? AppColors.subtleTeal
                          : AppColors.textMuted,
                      height: 1.3,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (hasAction) ...<Widget>[
            const SizedBox(width: AppSpacing.sm),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.warmIvory,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: AppColors.hairlineBorder),
              ),
              child: Icon(
                isValidLiveLink
                    ? Icons.open_in_new_rounded
                    : Icons.edit_note_rounded,
                size: 16,
                color: AppColors.midnightNavy,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
