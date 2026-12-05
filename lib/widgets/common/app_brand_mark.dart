import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';

/// Displays the bundled DevFolio geometric brand mark cleanly at any size.
class AppBrandMark extends StatelessWidget {
  const AppBrandMark({
    super.key,
    required this.assetPath,
    this.size = 40,
    this.borderRadius = 12,
  });

  final String assetPath;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.midnightNavy,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x180F172A),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.code_rounded,
              color: AppColors.champagne,
              size: size * 0.52,
            ),
          );
        },
      ),
    );
  }
}
