import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';

/// Circular student portrait widget with champagne accent framing and fallback.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.assetPath,
    this.size = 76,
    this.ringColor = AppColors.champagne,
    this.heroTag,
  });

  final String assetPath;
  final double size;
  final Color ringColor;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final Widget avatar = Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2.5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ringColor, width: 1.8),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x260F172A),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          assetPath,
          width: size,
          height: size,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.deepSlate,
              child: Icon(
                Icons.person_rounded,
                color: AppColors.textOnDark,
                size: size * 0.5,
              ),
            );
          },
        ),
      ),
    );

    if (heroTag == null) {
      return avatar;
    }

    return Hero(
      tag: heroTag!,
      child: avatar,
    );
  }
}
