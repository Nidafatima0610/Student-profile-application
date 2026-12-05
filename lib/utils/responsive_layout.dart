import 'package:flutter/material.dart';
import 'package:student_profile_application/utils/app_spacing.dart';

/// Screen size categories tailored for small, standard, and large Android devices.
enum ScreenSizeClass { compact, medium, expanded }

/// Helpers for responsive layout decisions without hardcoding pixel assumptions.
abstract final class ResponsiveLayout {
  static const double _compactBreakpoint = 360.0;
  static const double _expandedBreakpoint = 600.0;

  static ScreenSizeClass classify(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    if (width < _compactBreakpoint) {
      return ScreenSizeClass.compact;
    }
    if (width >= _expandedBreakpoint) {
      return ScreenSizeClass.expanded;
    }
    return ScreenSizeClass.medium;
  }

  static bool isCompact(BuildContext context) =>
      classify(context) == ScreenSizeClass.compact;

  static bool isExpanded(BuildContext context) =>
      classify(context) == ScreenSizeClass.expanded;

  static double horizontalPadding(BuildContext context) {
    switch (classify(context)) {
      case ScreenSizeClass.compact:
        return AppSpacing.lg;
      case ScreenSizeClass.medium:
        return AppSpacing.xl;
      case ScreenSizeClass.expanded:
        return AppSpacing.xxl;
    }
  }

  static double sectionGap(BuildContext context) =>
      isCompact(context) ? AppSpacing.lg : AppSpacing.xl;
}

/// Centers content cleanly on wider screens while keeping mobile views full-width.
class ResponsiveContentContainer extends StatelessWidget {
  const ResponsiveContentContainer({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final double horizontal = ResponsiveLayout.horizontalPadding(context);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppSpacing.maxContentWidth,
        ),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: horizontal),
          child: child,
        ),
      ),
    );
  }
}
