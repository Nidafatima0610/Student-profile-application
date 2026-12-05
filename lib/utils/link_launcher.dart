import 'package:flutter/material.dart';
import 'package:student_profile_application/app/app_theme.dart';
import 'package:url_launcher/url_launcher.dart';

/// Result status returned after attempting to open an external link or action.
enum LinkLaunchOutcome {
  launched,
  placeholderOrInvalid,
  unavailable,
}

/// Safe external URL, email, and phone launcher with validation and user feedback.
abstract final class LinkLauncher {
  /// Optional test hook allowing widget tests to observe launch URIs safely.
  static Future<bool> Function(Uri uri)? debugLauncherOverride;

  /// Returns true when [rawValue] is a non-placeholder, structurally valid URI.
  static bool isValidActionTarget(String? rawValue) {
    if (rawValue == null) return false;
    final String trimmed = rawValue.trim();
    if (trimmed.isEmpty) return false;

    final String lower = trimmed.toLowerCase();
    if (lower.contains('placeholder') ||
        lower.contains('your-') ||
        lower.contains('your.') ||
        lower.contains('example.com') ||
        lower.contains('username')) {
      return false;
    }

    final Uri? uri = Uri.tryParse(trimmed);
    if (uri == null || !uri.hasScheme) return false;

    switch (uri.scheme.toLowerCase()) {
      case 'https':
      case 'http':
        return uri.host.isNotEmpty && uri.host.contains('.');
      case 'mailto':
        return uri.path.contains('@') && uri.path.contains('.');
      case 'tel':
        final String digits = uri.path.replaceAll(RegExp(r'[^0-9+]'), '');
        final String rawNumbers = digits.replaceAll('+', '');
        if (rawNumbers.length < 7) return false;
        return !RegExp(r'^0+$').hasMatch(rawNumbers);
      default:
        return false;
    }
  }

  /// Launches [rawUrl] externally when valid; otherwise surfaces clear feedback.
  static Future<LinkLaunchOutcome> open(
    BuildContext context, {
    required String? rawUrl,
    required String label,
  }) async {
    if (!isValidActionTarget(rawUrl)) {
      _showFeedback(
        context,
        '$label uses an editable placeholder. Update it in portfolio_data.dart to enable launching.',
      );
      return LinkLaunchOutcome.placeholderOrInvalid;
    }

    final Uri uri = Uri.parse(rawUrl!.trim());

    try {
      final Future<bool> Function(Uri) launcher =
          debugLauncherOverride ?? _defaultLaunch;
      final bool opened = await launcher(uri);

      if (!opened && context.mounted) {
        _showFeedback(context, 'Unable to open $label on this device.');
      }
      return opened
          ? LinkLaunchOutcome.launched
          : LinkLaunchOutcome.unavailable;
    } catch (_) {
      if (context.mounted) {
        _showFeedback(context, 'Unable to open $label right now.');
      }
      return LinkLaunchOutcome.unavailable;
    }
  }

  static Future<bool> _defaultLaunch(Uri uri) async {
    final bool supported = await canLaunchUrl(uri);
    if (!supported) return false;
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static void _showFeedback(BuildContext context, String message) {
    final ScaffoldMessengerState? messenger =
        ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: AppTypography.body(
              fontSize: 13,
              weight: 500,
              color: AppColors.textOnDark,
            ),
          ),
          backgroundColor: AppColors.midnightNavy,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
  }
}
